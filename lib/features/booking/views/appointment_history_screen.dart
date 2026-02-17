import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:fitwnata_app/features/booking/controllers/appointment_controller.dart';
import 'package:fitwnata_app/features/booking/models/appointment_models.dart';

// --- CONSTANTS ---
const Color kPrimaryColor = Color(0xFF1B7B7B);
const Color kLightTealColor = Color(0xFFE0F2F2);
const Color kTextColorPrimary = Color(0xFF1E232C);
const Color kTextColorSecondary = Color(0xFF838BA1);
const Color kScreenBackground = Color(0xFFF7F8F8);
const Color kCancelledColor = Color(0xFFE57373);
const Color kCompletedColor = Color(0xFF81C784);
const Color kScheduledColor = Color(0xFF64B5F6);

class AppointmentHistoryScreen extends StatefulWidget {
  const AppointmentHistoryScreen({Key? key}) : super(key: key);

  @override
  State<AppointmentHistoryScreen> createState() => _AppointmentHistoryScreenState();
}

class _AppointmentHistoryScreenState extends State<AppointmentHistoryScreen>
    with SingleTickerProviderStateMixin {
  final AppointmentController _appointmentController =
      Get.put(AppointmentController());
  late TabController _tabController;
  final ScrollController _allAppointmentsScrollController = ScrollController();
  final ScrollController _upcomingAppointmentsScrollController = ScrollController();
  final ScrollController _historyAppointmentsScrollController = ScrollController();
  bool _isDataLoaded = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this, initialIndex: 0);
    
    // Add listeners for infinite scrolling
    _allAppointmentsScrollController.addListener(_scrollListener);
    _upcomingAppointmentsScrollController.addListener(_scrollListener);
    _historyAppointmentsScrollController.addListener(_scrollListener);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _allAppointmentsScrollController.removeListener(_scrollListener);
    _allAppointmentsScrollController.dispose();
    _upcomingAppointmentsScrollController.removeListener(_scrollListener);
    _upcomingAppointmentsScrollController.dispose();
    _historyAppointmentsScrollController.removeListener(_scrollListener);
    _historyAppointmentsScrollController.dispose();
    super.dispose();
  }

  void _loadInitialData() {
    if (!_isDataLoaded) {
      _isDataLoaded = true;
      // Use addPostFrameCallback to ensure the widget is built before loading data
      WidgetsBinding.instance.addPostFrameCallback((_) {
        // Load history first since it's the default active tab
        _appointmentController.loadAppointmentHistory();
        _appointmentController.loadAppointments();
        _appointmentController.loadUpcomingAppointments();
      });
    }
  }

  void _scrollListener() {
    // Check which tab is currently active and load more items if needed
    try {
      if (_tabController.index == 0) {
        // All appointments tab
        if (_allAppointmentsScrollController.hasClients &&
            _allAppointmentsScrollController.position.pixels >=
                _allAppointmentsScrollController.position.maxScrollExtent - 200 &&
            !_appointmentController.isLoading.value) {
          _appointmentController.loadMoreAppointments();
        }
      } else if (_tabController.index == 1) {
        // Upcoming appointments tab
        if (_upcomingAppointmentsScrollController.hasClients &&
            _upcomingAppointmentsScrollController.position.pixels >=
                _upcomingAppointmentsScrollController.position.maxScrollExtent - 200 &&
            !_appointmentController.isLoading.value) {
          _appointmentController.loadMoreUpcomingAppointments();
        }
      } else if (_tabController.index == 2) {
        // History appointments tab
        if (_historyAppointmentsScrollController.hasClients &&
            _historyAppointmentsScrollController.position.pixels >=
                _historyAppointmentsScrollController.position.maxScrollExtent - 200 &&
            !_appointmentController.isLoading.value) {
          _appointmentController.loadMoreAppointmentHistory();
        }
      }
    } catch (e) {
      // Silently handle scroll listener errors to prevent app crashes
      print('Scroll listener error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    // Load initial data after the first build
    _loadInitialData();
    
    return Scaffold(
      backgroundColor: kScreenBackground,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: kTextColorPrimary),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'My Appointments',
          style: TextStyle(
            color: kTextColorPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            child: TabBar(
              controller: _tabController,
              indicatorColor: kPrimaryColor,
              indicatorWeight: 3,
              labelColor: kPrimaryColor,
              unselectedLabelColor: kTextColorSecondary,
              tabs: const [
                Tab(text: 'All'),
                Tab(text: 'Upcoming'),
                Tab(text: 'History'),
              ],
              onTap: (value) {
                switch(value) {
                  case 0:
                    _appointmentController.loadAppointments();
                  case 1:
                    _appointmentController.loadUpcomingAppointments();
                  case 2:
                    _appointmentController.loadAppointmentHistory();

                }
              },
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildAllAppointments(),
                _buildUpcomingAppointments(),
                _buildAppointmentHistory(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAllAppointments() {
    return Obx(() {
      if (_appointmentController.isLoading.value && _appointmentController.allAppointments.isEmpty) {
        return const Center(child: CircularProgressIndicator());
      }

      if (_appointmentController.allAppointments.isEmpty) {
        return const Center(
          child: Text(
            'No appointments found',
            style: TextStyle(color: kTextColorSecondary),
          ),
        );
      }

      final appointments = _appointmentController.allAppointments;
      return RefreshIndicator(
        onRefresh: () async {
          _appointmentController.loadAppointments();
        },
        child: ListView.builder(
          controller: _allAppointmentsScrollController,
          padding: const EdgeInsets.all(20),
          itemCount: appointments.length + (_appointmentController.allAppointmentsPagination.value?.hasMorePages ?? false ? 1 : 0),
          itemBuilder: (context, index) {
            if (index == appointments.length) {
              // Show loading indicator at the bottom if there are more items to load
              return const Center(
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: CircularProgressIndicator(),
                ),
              );
            }
            
            final appointment = appointments[index];
            return _buildAppointmentCard(appointment);
          },
        ),
      );
    });
  }

  Widget _buildUpcomingAppointments() {
    return Obx(() {
      if (_appointmentController.isLoading.value && _appointmentController.upcomingAppointments.isEmpty) {
        return const Center(child: CircularProgressIndicator());
      }

      if (_appointmentController.upcomingAppointments.isEmpty) {
        return const Center(
          child: Text(
            'No upcoming appointments',
            style: TextStyle(color: kTextColorSecondary),
          ),
        );
      }

      final appointments = _appointmentController.upcomingAppointments;
      return RefreshIndicator(
        onRefresh: () async {
          _appointmentController.loadUpcomingAppointments();
        },
        child: ListView.builder(
          controller: _upcomingAppointmentsScrollController,
          padding: const EdgeInsets.all(20),
          itemCount: appointments.length + (_appointmentController.upcomingAppointmentsPagination.value?.hasMorePages ?? false ? 1 : 0),
          itemBuilder: (context, index) {
            if (index == appointments.length) {
              // Show loading indicator at the bottom if there are more items to load
              return const Center(
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: CircularProgressIndicator(),
                ),
              );
            }
            
            final appointment = appointments[index];
            return _buildAppointmentCard(appointment);
          },
        ),
      );
    });
  }

  Widget _buildAppointmentHistory() {
    return Obx(() {
      if (_appointmentController.isLoading.value && _appointmentController.appointmentHistory.isEmpty) {
        return const Center(child: CircularProgressIndicator());
      }

      if (_appointmentController.appointmentHistory.isEmpty) {
        return const Center(
          child: Text(
            'No appointment history',
            style: TextStyle(color: kTextColorSecondary),
          ),
        );
      }

      final appointments = _appointmentController.appointmentHistory;
      return RefreshIndicator(
        onRefresh: () async {
          _appointmentController.loadAppointmentHistory();
        },
        child: ListView.builder(
          controller: _historyAppointmentsScrollController,
          padding: const EdgeInsets.all(20),
          itemCount: appointments.length + (_appointmentController.appointmentHistoryPagination.value?.hasMorePages ?? false ? 1 : 0),
          itemBuilder: (context, index) {
            if (index == appointments.length) {
              // Show loading indicator at the bottom if there are more items to load
              return const Center(
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: CircularProgressIndicator(),
                ),
              );
            }
            
            final appointment = appointments[index];
            return _buildAppointmentCard(appointment);
          },
        ),
      );
    });
  }

  Widget _buildAppointmentCard(Appointment appointment) {
    final formattedDate =
        DateFormat('EEEE, MMM d, yyyy').format(appointment.scheduledAt);
    final formattedTime = DateFormat('h:mm a').format(appointment.scheduledAt);
    final statusColor = _getStatusColor(appointment.status);
    final statusText = _getStatusText(appointment.status);
    final professional = appointment.professional;
    final professionalType = appointment.professionalType;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  appointment.appointmentType
                      .replaceAll('_', ' ')
                      .capitalizeFirst!,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: kTextColorPrimary,
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    statusText,
                    style: TextStyle(
                      color: statusColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (professional != null) ...[
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: kLightTealColor,
                    ),
                    child: Icon(
                      Icons.person,
                      color: kPrimaryColor,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          professional.fullName,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: kTextColorPrimary,
                          ),
                        ),
                        Text(
                          professionalType,
                          style: const TextStyle(
                            fontSize: 12,
                            color: kTextColorSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ],
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: kLightTealColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    color: kPrimaryColor,
                    size: 16,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '$formattedDate at $formattedTime',
                      style: TextStyle(
                        color: kPrimaryColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${appointment.durationMinutes} min',
                  style: const TextStyle(
                    color: kTextColorSecondary,
                    fontSize: 14,
                  ),
                ),
                if (appointment.isScheduled) ...[
                  TextButton(
                    onPressed: () {
                      _showCancelDialog(appointment);
                    },
                    child: const Text(
                      'Cancel',
                      style: TextStyle(
                        color: kCancelledColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'confirmed':
      case 'pending':
        return kScheduledColor;
      case 'completed':
        return kCompletedColor;
      case 'cancelled':
        return kCancelledColor;
      default:
        return kTextColorSecondary;
    }
  }

  String _getStatusText(String status) {
    switch (status.toLowerCase()) {
      case 'confirmed':
        return 'Confirmed';
      case 'pending':
        return 'Pending';
      case 'completed':
        return 'Completed';
      case 'cancelled':
        return 'Cancelled';
      default:
        return status.capitalizeFirst ?? status;
    }
  }

  void _showCancelDialog(Appointment appointment) {
    Get.defaultDialog(
      title: 'Cancel Appointment',
      middleText:
          'Are you sure you want to cancel this appointment?\n\n${DateFormat('EEEE, MMM d, yyyy').format(appointment.scheduledAt)} at ${DateFormat('h:mm a').format(appointment.scheduledAt)}',
      textCancel: 'No',
      textConfirm: 'Yes, Cancel',
      confirmTextColor: Colors.white,
      onConfirm: () {
        _appointmentController.cancelAppointment(appointment.id);
        Get.back();
      },
      onCancel: () {
      },
    );
  }
}

extension StringExtension on String? {
  String? get capitalizeFirst {
    if (this == null || this!.isEmpty) return this;
    return this!.substring(0, 1).toUpperCase() + this!.substring(1);
  }
}