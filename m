Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798892341;
	b=PJjyFCceb8PDfSSnWtNDnkbEFA0ct1VyN7GlDnQBkvhcfyiggvjlxbn0381eSUaVUFCd
	 p656rC9RBr58ZFTZugs+PdA27o86rthmi3lkjYL8sSyH69ZaaBPiysvuwDV2xppZSoAoo
	 EMMxz3U3fH0DElGTZZj11tMYEpRFlVM2a3PC6k6aNglkR9hyqSfEYOg68sTcMIzas0kTi
	 7XXj3n+e07InPTB0QmjHF8DjZhzpiy+zxKcTG4dr1HDscnmhXUYDu4WzttQBq3xI0JAje
	 fo9AgJ3fM0gKPfZL9zlw93pnpsdP8Xzr5+S3fQQ5gO33EIZ8E21sWKwDvIM/8o0Ynqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798892341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=tfbLlO7SQjb+PymJrLoL2dO2JuitMe6UwicOjEtOjhI=;
	b=x6SuSIKPD7lR4gs73WZhqTZOrI2u3iuMgZe45UWrhUtpSUFCtuBJ0t8cF/34Wc/OCcez
	 dSNFxf9QxDFh0X7qJvZs/mPQ9c/7xCx+3+YxzSxNulIWWFsAdISfWuhAyo7Yc/HkcpSyR
	 cdbNjj2c997JtFNBDydMpJaS9Hg7OqSTcvodqvGWH51kSwkIu2jUKB4TaNY//J8KmyoN7
	 laA/LiKrRedFKqyLkCqVJre7rlEJhFznxHtG51Pub1g/tHRvGiPQjzaBdzzdF+Rf4IaQO
	 OVvi7RxrofD/hKFHTwfWrI0URt/vsc6yyKONfuZW/FFMvCeuzgjNJ2iI9VrNAxuT1yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V3gHjZUq;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23D00606A683
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 12:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23D00606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V3gHjZUq
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf34cbec06so39121925e9.1
        for <linux-input@vger.kernel.org>; Sat, 02 Jan 2027 04:19:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798892339; x=1799497139; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tfbLlO7SQjb+PymJrLoL2dO2JuitMe6UwicOjEtOjhI=;
        b=V3gHjZUqa7CT4fR8k4gnvdK3SP4F8BMHOv6mMb3JUAQhmoWsnI+PiJwDssWbTmu6Ja
         36qGlAaWBoha1Il8/4RGFIA8vzqKVI4NSbqPw0U50otAtWnOYi16iRMQyFijOOf0jcFi
         jIMUjICmjHBHhq7dJ8nPS9Pqzhf+R6Qg4U023OQo/Qd5tw1kLk+4gAURnrA3u7LOeJQb
         ciqARoFMgzDebRG3zlgAAkeYStC3rIN4dTLpHwl0pbjtXuM/9IIi1F4qNjT2msbKn0dI
         NnQeZcJTQpBFn9iQBy1OljNyTskdAUI8hk4ITIiP5C+1/wGbuuEjEGcWyLwUypHLlgC+
         n85A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798892339; x=1799497139;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tfbLlO7SQjb+PymJrLoL2dO2JuitMe6UwicOjEtOjhI=;
        b=WBs/5UxkOknKV4/CsXBDTZdBoJPgF4JMETwLfhcTHuUvpRXO84FLu+QWE8L7m1IZZ0
         PDCcmWkbE8S7W4eFcQZxELlP9QWqB5s7DzxtahvGYpxY89XnCBVlO+MQw/h5hzLxXINC
         zTirA4q2w+Q9nBo82vhqQYqHUazfg/KXvSM4u6C/6jDjBFzTkKomFSOSSwgci8m4n1kk
         xJxZ5rQ/phkzImuor1kF8Be8LSAYSgTVs1+CtTWH7jppYZg+NEEWz38gN3JhT9CYmf7i
         EkyDMF2G1BcYP/+ipwhzJJBnHqysmxXCWy7RdUdK3W+iaHpP4cL38Ykr6m6+6baruwSO
         VWRg==
X-Forwarded-Encrypted: i=1; AL+hErFl05CXtddMNJz2L9388+1fCQ++YR/XK5O3feUmrPeZl7JWREJSea8LaazROo1CVFiH7UwzyEA/ILudyQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHqOJ3/h8QBR4X49pzX2ZhlYE5cVSeczo3xGjB77oUITLv36BXX
	cYqCpAspO+fv6RCeUtlWaU9y4GbGiHMg4Wo/6TcyFRl1ewdkRvix+vVX
X-Gm-Gg: AZFdTZfapw4RrVY8YGo41IhOreC5zyLDDzlb5rOuTadvBmeqsj5x42UqlhQJ+9EwYwf
	4KT7hMVKEm+3tvm+E6kP35+W3QKefGJxoX5aN6Fd03U0SXKulh9s8HsYAfXejQtKeWntBPhRikM
	Zu9qR3u0XFm2oRe6avFhvtnmUCekGuJUP29vN8XlMqMRUKLYlptfVQwR5MHtK388nAYp3Y90TbU
	3WybkcKhR0w6tUji1BeuFNOii/Y0B4+ns352x3E+vuottXZmedj/rFvZ4pjGOAyYVXiEejHSijo
	6th5aX7gXPch4CaHxG3caoXddLrOzInR1rSXtxoqkSRj2liE3WBX4nDW1+CWZapqkU84hL96lQL
	gfqJ2WcoNmmcYD2UwmfLq0vHhv5GRcAPEgymuqOZA89miaLwxhCGWnS16299G03AbWVfi7EEv7P
	VrEIbgT9cZuYVeXbCbzpzDFKepX64c0t5vFV0Bts8HKeAPPTfdrlAfRBJYlXTcMkjwYSKJ8ISXW
	X5yRHR7ciugytbFaQhuY4TSt1yV8BCpoXLrn8m6DSBW1VFpTKOCdtDZX4934cKX0f2e+OIBL+la
	kfxc2ASCtqcVhBU0Bz5XQw/w1SJYw99nNJoYvlJgjFPhOfQVqcqtmTDWu5wiyorYKgwqfVolYn+
	/HdEoSnBrkAh/3kZfc2qHxQhEYBdBXsuBatNbiSA3Y6XKcYPwxJeJ9tGit/6M2dezZrEodbc=
X-Received: by 2002:a05:600c:3110:b0:4bd:c0fe:61e4 with SMTP id 5b1f17b1804b1-4bdcf8c940cmr593404715e9.17.1798892338912;
        Sat, 02 Jan 2027 04:18:58 -0800 (PST)
Received: from [192.168.8.171] (bl22-68-201.dsl.telepac.pt. [2.83.68.201])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102afe0sm937016205e9.6.2027.01.02.04.18.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 02 Jan 2027 04:18:58 -0800 (PST)
Message-ID: <eae37aed-e151-40b0-82bd-debbfa142489@gmail.com>
Date: Sat, 2 Jan 2027 12:18:57 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Pedro Francisco <pedrogfrancisco@gmail.com>
Subject: [PATCH RFC] iio: hid-sensor-trigger: Re-power runtime-active sensors
 on system resume
To: linux-iio@vger.kernel.org
Cc: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
 linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

When a HID sensor's runtime PM status is RPM_ACTIVE at system suspend
(for example because userspace holds power/control="on" or system sleep
occurs within the 3-second autosuspend window after a raw read),
hid_sensor_suspend() calls _hid_sensor_power_state(attrb, false). This
decrements data_ready to 0, closes the sensor hub device, and puts the
sensor into D4_POWER_OFF / NO_EVENTS, while dev->power.runtime_status
remains RPM_ACTIVE.

On system resume, hid_sensor_resume() schedules
hid_sensor_set_power_work(), which only calls
_hid_sensor_power_state(attrb, true) when user_requested_state is
non-zero (i.e. a triggered buffer is active). When user_requested_state
is 0, the sensor stays powered off even though the PM core still
considers it RPM_ACTIVE:

- Subsequent pm_runtime_resume_and_get() calls return 0 immediately
  without invoking hid_sensor_runtime_resume().
- If power/control="on" (preventing autosuspend from ever running),
  the sensor remains permanently powered off / frozen until userspace
  cycles power/control to "auto", waits for autosuspend, and re-enables
  it (or reloads the driver).
- Even with power/control="auto", if system sleep occurred inside the
  3-second autosuspend window, reads return stale/frozen data until the
  autosuspend timer finally expires and transitions runtime_status to
  RPM_SUSPENDED.

Re-power the sensor in hid_sensor_set_power_work() when runtime PM is
enabled and its runtime status is not suspended, guarded by
!atomic_read(&attrb->data_ready) to avoid double-opening if a runtime
suspend/resume cycle already ran before the work item executed.

Signed-off-by: Pedro Francisco <pedrogfrancisco@gmail.com>
---
Hi all,

I am sending this as an RFC to get feedback on the cleanest upstream
approach for a runtime-PM vs. system-resume state desynchronization in
hid-sensor-trigger.

=== Background & Real-World Motivation ===

I ran into this on a Lenovo Yoga 530-14ARR (81H9) with an ITE8396 I2C
HID sensor hub (048D:8396) running Linux 6.18.69 / 6.18.70:

- HID-SENSOR-200073.3.auto: accel_3d (hid-sensor-accel-3d / iio:device0)
- HID-SENSOR-2000e1.4.auto: custom sensor ("Lenovo Yoga" hinge/tilt
  fusion, bound to hid-sensor-custom)

On this ITE8396 firmware, whenever HID-SENSOR-200073 runtime-suspends
after its 3-second autosuspend delay, the hub powers down the screen
accelerometer and freezes 2000e1's hinge/tilt fusion values. To keep
tablet-mode detection working in userspace (without modifying kernel
drivers for the vendor-specific 2000e1 dependency), a small daemon holds
HID-SENSOR-200073.3.auto/power/control="on" while running and restores
"auto" on exit.

After S3 (deep) or hibernation/hybrid-sleep resume, 200073's sysfs
power/runtime_status still reports "active" (power/control="on"), yet
hid_sensor_suspend() put the sensor into D4/NO_EVENTS and
hid_sensor_set_power_work() did not power it back on because
user_requested_state == 0. Both 200073 and 2000e1 stayed permanently
frozen after resume until power/control was manually cycled
"auto" -> wait 3s -> "on".

=== Hardware-Independent Reproducer ===

The underlying PM mismatch does not depend on the Yoga/ITE8396 quirk
and should reproduce on any system with a HID sensor IIO device:

1. Read any raw channel once (e.g. cat /sys/bus/iio/devices/iio:device0/
   in_accel_x_raw) so hid_sensor_power_state() sets runtime_pm_enable=1
   and calls pm_runtime_enable(&pdev->dev).
2. echo on > /sys/bus/platform/devices/HID-SENSOR-200073.*.auto/power/control
   (confirm power/runtime_status is "active").
3. Suspend and resume the machine (S3 or hibernate).
4. Observe power/runtime_status is still "active", while the hardware
   was put into D4/NO_EVENTS with data_ready == 0. Subsequent raw reads
   hit pm_runtime_resume_and_get() -> 0 without calling
   hid_sensor_runtime_resume(), leaving the sensor powered off.

With the patch below applied on 6.18.69 / 6.18.70, S3 and hybrid-sleep
resume cycles reliably re-power the sensor and readings resume
immediately.

=== Open Questions / Design Trade-offs for Maintainers ===

Before preparing a proper v1 rebased on iio/testing, I would appreciate
guidance on which direction you prefer, as I see a few legitimate
concerns with this minimal patch:

1. pm_runtime_status_suspended() locking & async workqueue races:
   include/linux/pm_runtime.h notes that pm_runtime_status_suspended()
   can only be trusted under dev->power.lock or while runtime PM cannot
   change. Because hid_sensor_set_power_work() runs asynchronously
   after device_complete() re-enables runtime PM, runtime_status can
   change concurrently with the work item. Also, checking
   !atomic_read(&attrb->data_ready) before _hid_sensor_power_state(true)
   narrows, but does not fully close, a race against a concurrent
   hid_sensor_runtime_resume() (note: the existing user_requested_state
   check in hid_sensor_set_power_work() has no mutex serialization with
   hid_sensor_runtime_resume() either).

   Would you prefer:
   (a) Keeping the fix in hid_sensor_set_power_work() (possibly with
       serialization around _hid_sensor_power_state() / work cancellation
       in hid_sensor_suspend()),
   (b) Sampling !pm_runtime_status_suspended(dev) synchronously inside
       hid_sensor_resume() (where the PM core still holds runtime PM
       disabled) into a flag consumed by hid_sensor_set_power_work(), or
   (c) Switching hid_sensor_pm_ops to pm_runtime_force_suspend() /
       pm_runtime_force_resume()?
       (Option (c) looks idiomatic from a PM-core perspective, though
       note that hid_sensor_set_power_work() currently restores
       poll_interval / raw_hystersis / latency_ms asynchronously before
       powering on, and _hid_sensor_power_state(true) sleeps for
       poll_value * 2 ms, which would delay synchronous system resume
       if moved out of the workqueue.)

2. Expected post-resume state when suspend occurs inside the 3s window:
   With power/control="auto", if system sleep starts within 3 seconds
   of a raw read, dev->power.runtime_status is RPM_ACTIVE at suspend.
   Re-powering on resume restores consistency (and autosuspend will
   power it back down 3s later). Alternatively, syncing runtime PM to
   RPM_SUSPENDED during system suspend would avoid unnecessarily
   waking idle sensors on resume -- provided power/control="on"
   (usage_count > 0) still gets re-powered on resume. Which behavior
   matches your intent for hid-sensor-trigger?

3. Lazy pm_runtime_enable() note:
   Since pm_runtime_enable(&st->pdev->dev) is currently only called on
   the first hid_sensor_power_state() call (tracked via
   runtime_pm_enable), the runtime_pm_enable guard preserves existing
   behavior on !CONFIG_PM and before first use.

Disclosure: I used an LLM (Google Gemini) to help analyze the PM
callbacks and draft this RFC; I reproduced the issue and verified the
patch on my Yoga 530-14ARR hardware and take full responsibility for
this submission.

Thank you for your time and feedback!

 drivers/iio/common/hid-sensors/hid-sensor-trigger.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/common/hid-sensors/hid-sensor-trigger.c b/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
--- a/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
+++ b/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
@@ -198,7 +198,10 @@ static void hid_sensor_set_power_work(struct work_struct *work)
 	if (attrb->latency_ms > 0)
 		hid_sensor_set_report_latency(attrb, attrb->latency_ms);
 
-	if (atomic_read(&attrb->user_requested_state))
+	if ((atomic_read(&attrb->user_requested_state) ||
+	     (atomic_read(&attrb->runtime_pm_enable) &&
+	      !pm_runtime_status_suspended(&attrb->pdev->dev))) &&
+	    !atomic_read(&attrb->data_ready))
 		_hid_sensor_power_state(attrb, true);
 }
 
