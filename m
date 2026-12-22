Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968217;
	b=PhKlLsrUTDoxfmUXHcOTap9bvQDxNMMhrGsDSdBOHtz5oxRzDfQoI4gDfZbPMLWFN9+/
	 hUen5n7VIDEwW5Oo5NXrPDlAwITPpGspgEWcnLToQd7rnZezlvdRFFNEH43rRMCjnj1Vr
	 Vdrw0ORoleG4TpumLrH6oS4chx8EPQVHh/cKTCQ6ZUNxrZOaYjUEbsmfpugCec2v5aFei
	 H+kaKuMOfbtHjvWjp9BYDxvhr+VTux/GdnOY9wJcJayd1nTddez6L36k7lO0JcBQBeg63
	 jZL2LAQ+OrE4jIqf46PrWcBdwR/5QVFDLdTZ6rLT6qqUEzeNSDxssxiHxhHtT9nwbLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968217;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=keVJvkuoGuXoseENVYcJkq+ASHbk0ohWCKwwz6NxW10=;
	b=A2UObdJI2wCIxQo1+mo3OXWQPXiWLCfttuVaGPrVbtgPH0+8RCTNWACkh6lZGcBEt3V2
	 Z/XBfTbaMDvaNd5MttfDfVFBFDgGN20BQD/8o+JLi2hDAXgaD+tjDUILa+687k9Aa2ujz
	 CagQhBzE4VIW8sdSx+AAlfCN1rqdNrIYJb0I6xG9xq9C/91jR1OuslEA+bwXRvDjwzi52
	 +9RTeo3vRfBj8CV1aheeZNbTbJImagHcughdpdLzp+RlW7mIgNg1oi5+Ko7P12yTMJOEv
	 5xYBuiN1AiUu+KDHkriKz1gEbmKmiFWz1Rf1nfjYsdXL3yPx+Xc8xYmasBL/tjctq9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oR4kr7/i";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B65606A33A;
	Tue, 22 Dec 2026 19:36:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oR4kr7/i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58FE91F000D9;
	Tue, 22 Dec 2026 19:36:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968217;
	bh=keVJvkuoGuXoseENVYcJkq+ASHbk0ohWCKwwz6NxW10=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oR4kr7/iNu7U4OIYsnZ6mS8B0JXP6mwMXI0grFHy/1LlwkY5vsp2vFk3+lOuBojqC
	 MOS7uOwDxcrhpqCzo62MtPZd7h4Ac5HbltRb7re2aEzHaSeFt96fSGudmPPROdXIP1
	 ScN4uYQMFmIDkU/dQOm0bzLnIeGJcIJvD5RK9MXmL9fUxjAAg5CVoJZsLyYhqJ+RxU
	 iZZIr6/PmIaAuSLzFmI2RbGmi9uphQFX/Y4xM8EfJw8CxlbxXdJPOYn7EssNeExzlt
	 WBWsus77hQEqLLWiveBogv7/Co5Fjxg6hkrAEgFdNbOZzGKcIGybxMjX1kt3aCFc+K
	 ih7Z8Z72MSrlw==
From: Benjamin Tissoires <bentiss@kernel.org>
Date: Tue, 22 Dec 2026 20:36:02 +0100
Subject: [PATCH 11/20] selftests/hid: test unbind and detach racing HID-BPF
 users
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-wip-hid-bpf-fixes-v1-11-dae7bfb60e48@kernel.org>
References: <20261222-wip-hid-bpf-fixes-v1-0-dae7bfb60e48@kernel.org>
In-Reply-To: <20261222-wip-hid-bpf-fixes-v1-0-dae7bfb60e48@kernel.org>
To: Jiri Kosina <jikos@kernel.org>, Alexei Starovoitov <ast@kernel.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: Yifan Zhang <yfzhang23@stu.pku.edu.cn>, 
 Sechang Lim <rhkrqnwk98@gmail.com>, Xiang Mei <xmei5@asu.edu>, 
 Yassine Ouamer <yassine.ouamer@proton.me>, linux-kernel@vger.kernel.org, 
 linux-input@vger.kernel.org, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Benjamin Tissoires <bentiss@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797968183; l=13680;
 i=bentiss@kernel.org; s=20230215; h=from:subject:message-id;
 bh=CSHXK4Ounop+WCHbNtJGNVB67xvjXDrWhXGHmyet5QQ=;
 b=taRZ3AZqjASNBmKG0+snhpcf5iJyhx4ZaJjXh7EWXtKAaf88tc+DPMS4qWJLtM0CjRZ32NoD5
 6xh9hrVN0i+AQ46jx9j42HdciIXVx0jbGjIjD4Y+E8LmBKjv64m9A9T
X-Developer-Key: i=bentiss@kernel.org; a=ed25519;
 pk=7D1DyAVh6ajCkuUTudt/chMuXWIJHlv2qCsRkIizvFw=

Add two tests for HID-BPF users racing the device or their own detach:

- A device can still be used through hid_bpf_hw_request() while being
  unbound. The unbind must not complete before the answer.

- dispatch_hid_bpf_device_event() walks the programs under RCU, while
  hid_bpf_unreg() only waits for SRCU readers.

Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>
---
 tools/testing/selftests/hid/hid_bpf.c    | 181 +++++++++++++++++++++++++++++++
 tools/testing/selftests/hid/hid_common.h |  96 ++++++++++++++--
 tools/testing/selftests/hid/progs/hid.c  |  46 ++++++++
 3 files changed, 313 insertions(+), 10 deletions(-)

diff --git a/tools/testing/selftests/hid/hid_bpf.c b/tools/testing/selftests/hid/hid_bpf.c
index 8c41ebfb85e4..c73d70835b4e 100644
--- a/tools/testing/selftests/hid/hid_bpf.c
+++ b/tools/testing/selftests/hid/hid_bpf.c
@@ -1010,6 +1010,187 @@ TEST_F(hid_bpf, test_rdesc_fixup_change_uniq_name_phys)
 
 }
 
+struct race_thread_args {
+	struct __test_metadata *_metadata;
+	FIXTURE_DATA(hid_bpf) * self;
+	bool done;
+	int ret;
+};
+
+/* wait up to @ms milliseconds for *flag, set by another thread */
+static bool wait_for_flag(bool *flag, int ms)
+{
+	for (int i = 0; i < ms && !__atomic_load_n(flag, __ATOMIC_ACQUIRE); i++)
+		usleep(1000);
+
+	return __atomic_load_n(flag, __ATOMIC_ACQUIRE);
+}
+
+static void set_flag(bool *flag)
+{
+	__atomic_store_n(flag, true, __ATOMIC_RELEASE);
+}
+
+static void *raw_request_thread(void *arg)
+{
+	struct race_thread_args *args = arg;
+	struct hid_hw_request_syscall_args req = {
+		.retval = -1,
+		.type = HID_FEATURE_REPORT,
+		.request_type = HID_REQ_GET_REPORT,
+		.size = MAX_BUF_SIZE,
+	};
+	DECLARE_LIBBPF_OPTS(bpf_test_run_opts, tattrs,
+			    .ctx_in = &req,
+			    .ctx_size_in = sizeof(req),
+	);
+	int err;
+
+	req.hid = args->self->hid.hid_id;
+	req.data[0] = 1; /* report ID */
+
+	err = bpf_prog_test_run_opts(bpf_program__fd(args->self->skel->progs.hid_user_raw_request),
+				     &tattrs);
+	args->ret = err ?: req.retval;
+	set_flag(&args->done);
+
+	return NULL;
+}
+
+static int unbind_hid_device(struct uhid_device *hid)
+{
+	char path[PATH_MAX], name[32];
+	int fd, len, ret = 0;
+
+	len = snprintf(name, sizeof(name), "%04X:%04X:%04X.%04X",
+		       hid->bus, hid->vid, hid->pid, hid->hid_id);
+	snprintf(path, sizeof(path), "/sys/bus/hid/devices/%s/driver/unbind", name);
+
+	fd = open(path, O_WRONLY);
+	if (fd < 0)
+		return -errno;
+
+	if (write(fd, name, len) != len)
+		ret = -errno;
+
+	close(fd);
+	return ret;
+}
+
+static void *unbind_thread(void *arg)
+{
+	struct race_thread_args *args = arg;
+
+	args->ret = unbind_hid_device(&args->self->hid);
+	set_flag(&args->done);
+
+	return NULL;
+}
+
+/*
+ * Unbind the device while hid_bpf_hw_request() is in flight.
+ *
+ * Unbinding the driver (or reprobing the device) frees the reports in
+ * hid_close_report(), and hid_bpf_hw_request() uses them: the unbind must
+ * wait for the HID-BPF calls in flight.
+ *
+ * The request is held in the transport: uhid waits for userspace to answer
+ * UHID_GET_REPORT. The unbind must not complete before the answer.
+ */
+TEST_F(hid_bpf, test_unbind_race_raw_request)
+{
+	struct race_thread_args request = {
+		._metadata = _metadata,
+		.self = self,
+	};
+	struct race_thread_args unbind = {
+		._metadata = _metadata,
+		.self = self,
+	};
+	pthread_t request_tid, unbind_tid;
+	bool unbound_during_request;
+	int err;
+
+	LOAD_BPF;
+
+	uhid_hold_get_report(&self->hid);
+
+	err = pthread_create(&request_tid, NULL, raw_request_thread, &request);
+	ASSERT_EQ(err, 0) TH_LOG("could not start the request thread: %d", err);
+
+	ASSERT_TRUE(uhid_wait_get_report(&self->hid)) TH_LOG("the request never reached uhid");
+
+	err = pthread_create(&unbind_tid, NULL, unbind_thread, &unbind);
+	ASSERT_EQ(err, 0) TH_LOG("could not start the unbind thread: %d", err);
+
+	/* give the unbind one second to (wrongly) complete */
+	unbound_during_request = wait_for_flag(&unbind.done, 1000);
+
+	ASSERT_OK(uhid_get_report_reply(_metadata, &self->hid));
+
+	pthread_join(request_tid, NULL);
+	pthread_join(unbind_tid, NULL);
+
+	ASSERT_EQ(unbind.ret, 0) TH_LOG("unbind failed: %d", unbind.ret);
+	ASSERT_FALSE(unbound_during_request)
+		TH_LOG("the device was unbound under hid_bpf_hw_request()");
+	ASSERT_EQ(request.ret, 2);
+}
+
+static void *input_event_thread(void *arg)
+{
+	struct race_thread_args *args = arg;
+	struct __test_metadata *_metadata = args->_metadata;
+	__u8 buf[3] = { 1, 2, 3 };
+
+	args->ret = uhid_send_event(_metadata, &args->self->hid, buf, sizeof(buf));
+	set_flag(&args->done);
+
+	return NULL;
+}
+
+/*
+ * Detach a hid_device_event program while it runs.
+ *
+ * Once the detach returned, the program must not run anymore. The program
+ * (test_slow_event) keeps running until userspace tells it the detach
+ * returned, or for one second, and records which came first.
+ */
+TEST_F(hid_bpf, test_unreg_race_device_event)
+{
+	const struct test_program progs[] = {
+		{ .name = "hid_test_slow_event" },
+	};
+	struct race_thread_args event = {
+		._metadata = _metadata,
+		.self = self,
+	};
+	pthread_t tid;
+	int err;
+
+	LOAD_PROGRAMS(progs);
+
+	self->skel->bss->slow_event_armed = 1;
+
+	err = pthread_create(&tid, NULL, input_event_thread, &event);
+	ASSERT_EQ(err, 0) TH_LOG("could not start the event thread: %d", err);
+
+	for (int i = 0; i < 2000 && !self->skel->bss->slow_event_entered; i++)
+		usleep(1000);
+	ASSERT_TRUE(self->skel->bss->slow_event_entered)
+		TH_LOG("the program never ran");
+
+	err = bpf_link__detach(self->hid_links[0]);
+	self->skel->bss->slow_event_detached = 1;
+
+	pthread_join(tid, NULL);
+
+	ASSERT_OK(err) TH_LOG("detach failed: %d", err);
+	ASSERT_OK(event.ret) TH_LOG("sending the event failed: %d", event.ret);
+	ASSERT_EQ(self->skel->bss->slow_event_ran_after_detach, 0)
+		TH_LOG("the program was still running after its detach returned");
+}
+
 static int libbpf_print_fn(enum libbpf_print_level level,
 			   const char *format, va_list args)
 {
diff --git a/tools/testing/selftests/hid/hid_common.h b/tools/testing/selftests/hid/hid_common.h
index b7890ba2878f..3834ae900f69 100644
--- a/tools/testing/selftests/hid/hid_common.h
+++ b/tools/testing/selftests/hid/hid_common.h
@@ -28,6 +28,17 @@ struct uhid_device {
 	__u32 vid;
 	__u32 pid;
 	pthread_t tid;		/* thread for reading uhid events */
+
+	/*
+	 * When hold_get_report is set, UHID_GET_REPORT is not answered: the
+	 * request is recorded and signaled, the test answers it with
+	 * uhid_get_report_reply().
+	 */
+	pthread_mutex_t get_report_mtx;
+	pthread_cond_t get_report_cond;
+	bool hold_get_report;
+	bool get_report_pending;
+	__u32 get_report_id;
 };
 
 static unsigned char rdesc[] = {
@@ -191,9 +202,11 @@ static void uhid_destroy(struct __test_metadata *_metadata, struct uhid_device *
 	uhid_write(_metadata, hid->uhid_fd, &ev);
 }
 
-static int uhid_event(struct __test_metadata *_metadata, int fd)
+static int uhid_event(struct __test_metadata *_metadata, struct uhid_device *hid)
 {
 	struct uhid_event ev, answer;
+	int fd = hid->uhid_fd;
+	bool held = false;
 	ssize_t ret;
 
 	memset(&ev, 0, sizeof(ev));
@@ -242,6 +255,17 @@ static int uhid_event(struct __test_metadata *_metadata, int fd)
 	case UHID_GET_REPORT:
 		UHID_LOG("UHID_GET_REPORT from uhid-dev");
 
+		pthread_mutex_lock(&hid->get_report_mtx);
+		if (hid->hold_get_report) {
+			hid->get_report_id = ev.u.get_report.id;
+			hid->get_report_pending = true;
+			pthread_cond_signal(&hid->get_report_cond);
+			held = true;
+		}
+		pthread_mutex_unlock(&hid->get_report_mtx);
+		if (held)
+			break;
+
 		answer.type = UHID_GET_REPORT_REPLY;
 		answer.u.get_report_reply.id = ev.u.get_report.id;
 		answer.u.get_report_reply.err = ev.u.get_report.rnum == 1 ? 0 : -EIO;
@@ -268,18 +292,18 @@ static int uhid_event(struct __test_metadata *_metadata, int fd)
 }
 
 struct uhid_thread_args {
-	int fd;
+	struct uhid_device *hid;
 	struct __test_metadata *_metadata;
 };
 static void *uhid_read_events_thread(void *arg)
 {
 	struct uhid_thread_args *args = (struct uhid_thread_args *)arg;
 	struct __test_metadata *_metadata = args->_metadata;
+	struct uhid_device *hid = args->hid;
 	struct pollfd pfds[1];
-	int fd = args->fd;
 	int ret = 0;
 
-	pfds[0].fd = fd;
+	pfds[0].fd = hid->uhid_fd;
 	pfds[0].events = POLLIN;
 
 	uhid_stopped = false;
@@ -291,7 +315,7 @@ static void *uhid_read_events_thread(void *arg)
 			break;
 		}
 		if (pfds[0].revents & POLLIN) {
-			ret = uhid_event(_metadata, fd);
+			ret = uhid_event(_metadata, hid);
 			if (ret)
 				break;
 		}
@@ -300,20 +324,25 @@ static void *uhid_read_events_thread(void *arg)
 	return (void *)(long)ret;
 }
 
-static int uhid_start_listener(struct __test_metadata *_metadata, pthread_t *tid, int uhid_fd)
+static int uhid_start_listener(struct __test_metadata *_metadata, struct uhid_device *hid)
 {
 	struct uhid_thread_args args = {
-		.fd = uhid_fd,
+		.hid = hid,
 		._metadata = _metadata,
 	};
 	int err;
 
+	pthread_mutex_init(&hid->get_report_mtx, NULL);
+	pthread_cond_init(&hid->get_report_cond, NULL);
+	hid->hold_get_report = false;
+	hid->get_report_pending = false;
+
 	pthread_mutex_lock(&uhid_started_mtx);
-	err = pthread_create(tid, NULL, uhid_read_events_thread, (void *)&args);
+	err = pthread_create(&hid->tid, NULL, uhid_read_events_thread, (void *)&args);
 	ASSERT_EQ(0, err) {
 		TH_LOG("Could not start the uhid thread: %d", err);
 		pthread_mutex_unlock(&uhid_started_mtx);
-		close(uhid_fd);
+		close(hid->uhid_fd);
 		return -EIO;
 	}
 	pthread_cond_wait(&uhid_started, &uhid_started_mtx);
@@ -322,6 +351,53 @@ static int uhid_start_listener(struct __test_metadata *_metadata, pthread_t *tid
 	return 0;
 }
 
+/* hold the next UHID_GET_REPORTs until uhid_get_report_reply() */
+static __maybe_unused void uhid_hold_get_report(struct uhid_device *hid)
+{
+	pthread_mutex_lock(&hid->get_report_mtx);
+	hid->hold_get_report = true;
+	pthread_mutex_unlock(&hid->get_report_mtx);
+}
+
+/* wait up to 2 seconds for a held UHID_GET_REPORT */
+static __maybe_unused bool uhid_wait_get_report(struct uhid_device *hid)
+{
+	struct timespec deadline;
+	bool pending;
+
+	clock_gettime(CLOCK_REALTIME, &deadline);
+	deadline.tv_sec += 2;
+
+	pthread_mutex_lock(&hid->get_report_mtx);
+	while (!hid->get_report_pending &&
+	       !pthread_cond_timedwait(&hid->get_report_cond, &hid->get_report_mtx, &deadline))
+		;
+	pending = hid->get_report_pending;
+	pthread_mutex_unlock(&hid->get_report_mtx);
+
+	return pending;
+}
+
+/* answer the held UHID_GET_REPORT with feature_data */
+static __maybe_unused int uhid_get_report_reply(struct __test_metadata *_metadata,
+						 struct uhid_device *hid)
+{
+	struct uhid_event answer = {
+		.type = UHID_GET_REPORT_REPLY,
+	};
+
+	pthread_mutex_lock(&hid->get_report_mtx);
+	answer.u.get_report_reply.id = hid->get_report_id;
+	hid->get_report_pending = false;
+	pthread_mutex_unlock(&hid->get_report_mtx);
+
+	answer.u.get_report_reply.err = 0;
+	answer.u.get_report_reply.size = sizeof(feature_data);
+	memcpy(answer.u.get_report_reply.data, feature_data, sizeof(feature_data));
+
+	return uhid_write(_metadata, hid->uhid_fd, &answer);
+}
+
 static int uhid_send_event(struct __test_metadata *_metadata, struct uhid_device *hid,
 			   __u8 *buf, size_t size)
 {
@@ -492,7 +568,7 @@ static int setup_uhid(struct __test_metadata *_metadata, struct uhid_device *hid
 	ASSERT_GT(hid->hid_id, 0)
 		TH_LOG("Could not locate uhid device id: %d", hid->hid_id);
 
-	ret = uhid_start_listener(_metadata, &hid->tid, hid->uhid_fd);
+	ret = uhid_start_listener(_metadata, hid);
 	ASSERT_EQ(0, ret) {
 		TH_LOG("could not start udev listener: %d", ret);
 		close(hid->uhid_fd);
diff --git a/tools/testing/selftests/hid/progs/hid.c b/tools/testing/selftests/hid/progs/hid.c
index 48aa8088cc53..004e3cce68b6 100644
--- a/tools/testing/selftests/hid/progs/hid.c
+++ b/tools/testing/selftests/hid/progs/hid.c
@@ -639,3 +639,49 @@ SEC(".struct_ops.link")
 struct hid_bpf_ops test_infinite_loop_input_report = {
 	.hid_device_event = (void *)hid_test_infinite_loop_input_report,
 };
+
+/*
+ * A hid_device_event program that keeps running until userspace tells it
+ * its link has been detached, or for one second: tells whether the detach
+ * waited for the running program.
+ */
+int slow_event_armed;
+int slow_event_entered;
+int slow_event_detached;
+int slow_event_ran_after_detach;
+
+static long slow_event_wait(__u64 index, void *deadline)
+{
+	if (slow_event_detached)
+		return 1;
+
+	return bpf_ktime_get_ns() > *(__u64 *)deadline;
+}
+
+SEC("?struct_ops/hid_device_event")
+int BPF_PROG(hid_test_slow_event, struct hid_bpf_ctx *hctx, enum hid_report_type type)
+{
+	__u64 deadline;
+	int i;
+
+	if (!slow_event_armed)
+		return 0;
+
+	slow_event_armed = 0;
+	slow_event_entered = 1;
+
+	deadline = bpf_ktime_get_ns() + 1000ULL * 1000 * 1000;
+	for (i = 0; i < 1024; i++) {
+		bpf_loop(1 << 20, slow_event_wait, &deadline, 0);
+		if (slow_event_detached || bpf_ktime_get_ns() > deadline)
+			break;
+	}
+
+	slow_event_ran_after_detach = slow_event_detached;
+	return 0;
+}
+
+SEC(".struct_ops.link")
+struct hid_bpf_ops test_slow_event = {
+	.hid_device_event = (void *)hid_test_slow_event,
+};

-- 
2.56.1

