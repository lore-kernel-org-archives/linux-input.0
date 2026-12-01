Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143775;
	b=ckFdB5XAlMdBIRVzdtiwPy1oWP9ipWvcMeblkSO4YoYSvLb0Z1a+c9Jqr8rB0H+PFm3i
	 V/5i10dRggSSaDrp5SWLQm2xUtmbntQsmVoyIvE4S20dkZ6lw1b8zhgJNUoYhcaA/YvYa
	 3fZhvzRHDif3zP9g7t0Enr36UzNBQ/KUROfCKPGZc+njJkvUH42v4Wl5k6BePIiaWC/Xv
	 HVYDkNXElVvCa9Y2eb4cfC91L57iYc+AC5gRpJj/1qGpEOkZ9KCsQeah+6045PCAJp39K
	 4loZseLRtKYfvQBOxGO5OX+MH3A2Zotsi4kZUeGuj1ZcWMqUG5sFdEF1mJWR3hGMMyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8vuQ9CmvAU43xwSyUmhcc+o8f1/2HJjlVll1d08S2Ac=;
	b=2SGFGxEY6pI9CYXwI9r6yq7T64l7iAy+Ywnex2fcEBQaCU1s2jJqNifzUoRjqyTyJpwL
	 L00QE4PbAbtTNOgvziVSNchZAzcLbPokP1pvDEU2/mfpsrtu0xOSAtLhEwLn5tbnZjErm
	 +0JSGGUniSPUPYkt2qOjmNTjO01mjvhlOFgYQNHJfYREh6AU7heDg/BliKt0y2uqcOynk
	 LU/SlsgZD7DhpDxTSf4Y5QbZKIYME8+vLQBZUCxz2+HKUJB51ihvQDLMmVgGIk0nGfGdb
	 VkJ+fY5BcPAeDhbAUCX3kYDRegIxRrYi+ayGR0ntJKeEdXNBiKGzNjofnfL7vtE0bfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kenhou.net;
	spf=none smtp.mailfrom=kenhou.net;
	dkim=pass header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cJs12cJ5;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF58606A325
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 16:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AF58606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kenhou.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=kenhou.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cJs12cJ5
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386d822a548so808110eec.0
        for <linux-input@vger.kernel.org>; Tue, 01 Dec 2026 08:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kenhou-net.20260707.gappssmtp.com; s=20260707; t=1796143774; x=1796748574; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8vuQ9CmvAU43xwSyUmhcc+o8f1/2HJjlVll1d08S2Ac=;
        b=cJs12cJ5nrqF/CFI+GpLMDA8kVuGhaypqtOrGMGbtGb0dd8FDC0h3lH5RJAUXDK4N+
         9xebwg3X5H4W+C4b1qVx13ldVgzossbpHFu/2niQ9BUVTNWNa9+jjvdRy5hfjZaCnx+N
         xfy5tlRRBRHD3JvePsmVewUqUggNfsVpfoEQrkeIIHQJ1UwoGPVXeilYfaZL9EWuUkzO
         270sSmB5UKPRhLuRrteI6totiq8J1Li0GSQak6EW6CkNNOSaq0RESBH5I78/goNgqbhb
         RtHm/MtRmnplwMJu4JJpXZ/qP6juSmRFdu/xImUuYEh2mCviCCrmnmVLMcYVblv8/Zv7
         ZVpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143774; x=1796748574;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8vuQ9CmvAU43xwSyUmhcc+o8f1/2HJjlVll1d08S2Ac=;
        b=C+278XXzE8FT9RwddOFp89HB3XpsnlBuv+Sl+PBRD5Xt6C6zujugeR3LKDuXrh/ISv
         DaY0dmw7YbXEeHHErz6MI73vnSwCx8YCfK9CGlwxQqEh/DfAvMoIjz9crrbYqW4wobCf
         FSmGWnBoGkJhAwtyJa2hHNcrgzn4+DUGJ98Jsg7sDGF+QFMCWyq2EwxSAVVPEEwTOlAs
         zVf7NwvScYRBNf79AkwllVMpfmxjK0p8t6bsOord8QAEtgLkDTETk+sCRRfB94QwnCcZ
         6oPzgGWjlvUA8RVZ3SnSGh5ScvqR8dXy/MDHWsdrz/8khH3KCkuEgZdfVelx9mBl+j3W
         bNFg==
X-Gm-Message-State: APuU4Z8rxz2CCwEN+ma6uNwmAIVHDI9+MdNMp37xwtt2ITiUVu8Kb64p
	srAYIbidYN3j4p1ddeFWsuVHHwrUZASZ67aN0GJUTMoLnpm6QoWRqoU/I1siwyVLqNI=
X-Gm-Gg: AZFdTZcZ0yOCeAnZl0qYPUY5JWha9maKS3JwslEe9fjFv64c6UyNW8ITAy7fC2eRujS
	2r73P3x97ddIGfEHX08oWCztc6kesqHxtdjNGM0uVNiAlF1RY3IHK4RqSphNR8jAsUqPq1AnLxV
	7Fr4GZUj9q4d2ts4j8E62i8hsXkDXSGAHMa+ckMK6z1+U0v4URbXHwp95YR3/9/uNeeV1ecBECU
	6hYgxQKhlBidIQGVQikBNXr4+m9TRHo6TZqL2Pk27Mf/Gdll+lPpV+xMdJv4sitWX9YXXCGYIEF
	9a19ASglqiH/QpjwD3/V6AET1iPbYV0tvM/d68J6WUe+8/cHS2SK+esMM0840jEfA4Zv7k90XG6
	ZxxjtJo4DqjLq7mEwcpAALcjaGCPMnntyp5nkRpVs/cmwfp27Dt9smXPI3fbjqKIeufHV6of+u1
	cZ+spuhd9A+xKIFDVH7XOtOEhofXb0mkBMPGYA5zdZLgw5FsrxYLIqUXa+LQnJxicO3a89/FYuk
	Uq8FQJljKjssSdq/yTyka21olsvOln05ezFeO5/8c6EZLT7nuE34bDWYt9/XnJ956mM1xd/NVzx
	jQqZ0eyvmaGLbSZlmzUdv6SGzbBSnjIwCMtRiuxNC+CEgI0h3wWJwR/D+dtOylPzBsl3TsyEJdE
	nYG8QWQMg+dGhP5rq4OLwo3w9bsjo/A0Z2d0S
X-Received: by 2002:a05:701b:21c8:b0:144:fd17:3b21 with SMTP id a92af1059eb24-1b5566e577bmr52514436c88.0.1796143774232;
        Tue, 01 Dec 2026 08:49:34 -0800 (PST)
Received: from kenhou-claw.tailf09bb7.ts.net ([2400:4051:e0c3:e700:b2d2:93a3:a450:45ae])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5568592adsm83879979c88.15.2026.12.01.08.49.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:49:33 -0800 (PST)
From: Kenhou Iijima <kenhou@kenhou.net>
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Ana Veto <green.koala2979@fastmail.com>,
	Kenhou Iijima <kenhou@kenhou.net>
Subject: [PATCH v4] HID: hid-msi: Guard against delayed 0x06 MCU ACKs
Date: Wed,  2 Dec 2026 01:49:31 +0900
Message-ID: <20261201164931.12935-1-kenhou@kenhou.net>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On the MSI Claw handhelds (e.g. 0db0:1901), some timeout-0 commands
answer with more than one generic 0x06 ACK, and neither the count nor
the timing is fixed:
- SYNC_TO_ROM (0x22) emits an immediate ACK (~4 ms) plus a flash
  commit ACK ~515-565 ms later on firmware 2.30, or sometimes only the
  single ~515-565 ms commit ACK.
- SWITCH_MODE (0x24) can answer with a second ACK ~15-21 ms after the
  command (~4-8 ms after the first), though issuing READ_GAMEPAD_MODE
  immediately afterwards suppresses that second ACK.
- If a timeout-0 command such as SWITCH_MODE is issued while
  SYNC_TO_ROM is committing to flash, the MCU queues its 0x06 ACKs
  behind the flash commit and emits them in a ~16 ms burst right after
  the commit ACK.

Two bugs occur in CLAW_COMMAND_TYPE_ACK when these delayed 0x06 packets
arrive after timeout-0 returns:
1. waiting_cmd only ignores 0x06 when it equals CLAW_COMMAND_TYPE_NONE.
   If a delayed 0x06 arrives during a read command (e.g.
   READ_GAMEPAD_MODE after an RGB update), it completes send_cmd_complete
   early without parsing the read reply, returning stale cached data.
   Expected delayed ACKs also emit "Got unexpected ACK from MCU" at
   dev_warn level.
2. If a subsequent WRITE_PROFILE_DATA (0x21) executes inside the delayed
   ACK window of an earlier SYNC_TO_ROM, SWITCH_MODE, or post-commit
   queued ACK burst, the leftover 0x06 matches waiting_cmd ==
   WRITE_PROFILE_DATA and completes the new write prematurely.

Fix both parts without relying on fragile ACK counting:
- Complete send_cmd_complete on a generic 0x06 ACK only while
  waiting_cmd == CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA, and downgrade
  leftover 0x06 messages to dev_dbg including waiting_cmd.
- Track a unified 35 ms 0x06 quiet window (ack_quiet_until) for
  non-SYNC_TO_ROM timeout-0 commands inside cfg_mutex, and track the
  SYNC_TO_ROM commit window (700 ms fallback, 100 ms minimum commit
  threshold) outside cfg_mutex via rom_sync_complete, clearing both on
  remove and suspend. Wait for active windows only before issuing
  WRITE_PROFILE_DATA (serialized with SYNC_TO_ROM by rom_mutex) so reads
  and SWITCH_MODE stay unblocked. When a commit-window 0x06 arrives
  outside an active TX quiet window, complete rom_sync_complete early and
  open a 35 ms quiet window to absorb any queued timeout-0 ACK burst.

Note that back-to-back WRITE_PROFILE_DATA stores after SYNC_TO_ROM now
wait up to ~515-565 ms (700 ms fallback) for the flash commit window to
settle instead of risking premature completion; reads and mode switches
are not delayed and no writes are dropped.

Fixes: a9517958e828 ("HID: hid-msi: Add MSI Claw configuration driver")
Reported-by: Derek J. Clark <derekjohn.clark@gmail.com>
Closes: https://lore.kernel.org/r/20261201012506.2313913-1-derekjohn.clark@gmail.com
Signed-off-by: Kenhou Iijima <kenhou@kenhou.net>
---
Changes in v4:
- Replace the waiting_cmd-only guard from v3 with delayed-0x06 ACK
  window tracking (unified 35 ms ack_quiet_until inside cfg_mutex plus
  SYNC_TO_ROM commit window via rom_sync_complete outside cfg_mutex),
  draining active windows only before WRITE_PROFILE_DATA so reads and
  SWITCH_MODE stay unblocked.
- Clear active windows on remove and suspend, and document the
  rom_mutex serialization invariant with lockdep_assert_held().
- Tested Derek's late_acks counter proposal on a Claw 8 AI+ (fw 2.30)
  with all userspace daemons stopped; it hit -EBUSY because firmware
  emits a variable number of 0x06 ACKs and a pending counter consumes
  a subsequent write's own immediate ACK before the delayed ACK arrives.
- Credit Derek J. Clark with Reported-by and Closes for identifying the
  WRITE_PROFILE_DATA window race.
 drivers/hid/hid-msi.c | 149 +++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 147 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 23d731f700..9614f708b1 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -21,6 +21,7 @@
 #include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/hid.h>
+#include <linux/jiffies.h>
 #include <linux/kobject.h>
 #include <linux/led-class-multicolor.h>
 #include <linux/leds.h>
@@ -339,6 +340,12 @@ struct claw_drvdata {
 	spinlock_t profile_lock; /* Lock for profile_pending read/write */
 	struct hid_device *hdev;
 	bool orphan_ack_pending;
+	struct completion rom_sync_complete;
+	unsigned long rom_sync_min_ack; /* earliest jiffies for commit ACK */
+	unsigned long rom_sync_until; /* SYNC_TO_ROM delayed ACK deadline */
+	unsigned long ack_quiet_until; /* quiet deadline before profile write */
+	bool rom_sync_pending; /* guarded by cmd_lock */
+	bool ack_quiet_pending; /* guarded by cmd_lock */
 	struct mutex cfg_mutex; /* mutex for synchronous data */
 	struct mutex rom_mutex; /* mutex for SYNC_TO_ROM calls */
 	spinlock_t cmd_lock; /* Lock for cmd data read/write */
@@ -486,6 +493,30 @@ static int claw_profile_event(struct claw_drvdata *drvdata, struct claw_command_
 	return 0;
 }
 
+static unsigned long claw_ack_window_remaining(struct claw_drvdata *drvdata,
+					       bool *pending, unsigned long until)
+{
+	lockdep_assert_held(&drvdata->cmd_lock);
+
+	if (!*pending)
+		return 0;
+
+	if (time_before(jiffies, until))
+		return until - jiffies;
+
+	*pending = false;
+	return 0;
+}
+
+static void claw_clear_ack_windows(struct claw_drvdata *drvdata)
+{
+	scoped_guard(spinlock_irqsave, &drvdata->cmd_lock) {
+		drvdata->rom_sync_pending = false;
+		drvdata->ack_quiet_pending = false;
+		complete_all(&drvdata->rom_sync_complete);
+	}
+}
+
 static int claw_raw_event(struct claw_drvdata *drvdata, struct hid_report *report,
 			  u8 *data, int size)
 {
@@ -525,14 +556,43 @@ static int claw_raw_event(struct claw_drvdata *drvdata, struct hid_report *repor
 
 		break;
 	case CLAW_COMMAND_TYPE_ACK:
+		/*
+		 * SYNC_TO_ROM can emit an immediate ACK (~4 ms) and a flash
+		 * commit ACK (~515-565 ms), or only the commit ACK. Once a
+		 * commit-window 0x06 arrives outside an active TX quiet
+		 * window, mark the ROM sync settled and open a 35 ms quiet
+		 * window to absorb any timeout-0 ACKs (e.g. SWITCH_MODE)
+		 * that the MCU queued behind the flash commit.
+		 */
+		if (!claw_ack_window_remaining(drvdata,
+					       &drvdata->ack_quiet_pending,
+					       drvdata->ack_quiet_until) &&
+		    drvdata->rom_sync_pending &&
+		    time_after_eq(jiffies, drvdata->rom_sync_min_ack)) {
+			drvdata->rom_sync_pending = false;
+			drvdata->ack_quiet_until = jiffies + msecs_to_jiffies(35) + 1;
+			drvdata->ack_quiet_pending = true;
+			complete_all(&drvdata->rom_sync_complete);
+		}
+
 		if (drvdata->orphan_ack_pending) {
 			drvdata->orphan_ack_pending = false;
 			complete(&drvdata->orphan_ack_complete);
 			break;
 		}
 
-		if (drvdata->waiting_cmd == CLAW_COMMAND_TYPE_NONE) {
-			dev_warn(&drvdata->hdev->dev, "Got unexpected ACK from MCU, ignoring\n");
+		if (drvdata->waiting_cmd != CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA) {
+			/*
+			 * Only WRITE_PROFILE_DATA waits for a generic 0x06 ACK;
+			 * reads wait for their own ACK command type. Delayed
+			 * 0x06 ACKs from SYNC_TO_ROM (~515-565 ms) or
+			 * SWITCH_MODE (~15-21 ms) arrive after timeout-0
+			 * returns and must not complete an in-flight read
+			 * early.
+			 */
+			dev_dbg(&drvdata->hdev->dev,
+				"Got unexpected ACK from MCU, ignoring (waiting CMD: %x)\n",
+				drvdata->waiting_cmd);
 			break;
 		}
 
@@ -585,6 +645,27 @@ static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 			drvdata->orphan_ack_pending = false;
 	}
 
+	/*
+	 * Drain any 35 ms 0x06 quiet window (from a non-sync timeout-0 command
+	 * such as SWITCH_MODE/RESET_DEVICE, or right after a SYNC_TO_ROM
+	 * commit ACK when queued timeout-0 ACKs may burst) before sending
+	 * WRITE_PROFILE_DATA so a leftover 0x06 cannot complete it early.
+	 */
+	if (index == CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA) {
+		for (;;) {
+			unsigned long remaining;
+
+			scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
+				remaining = claw_ack_window_remaining(drvdata,
+								      &drvdata->ack_quiet_pending,
+								      drvdata->ack_quiet_until);
+			if (!remaining)
+				break;
+			if (msleep_interruptible(jiffies_to_msecs(remaining) + 1))
+				return -ERESTARTSYS;
+		}
+	}
+
 	if (header_size + len > CLAW_PACKET_SIZE)
 		return -EINVAL;
 
@@ -604,9 +685,20 @@ static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 			drvdata->waiting_cmd = index;
 			drvdata->cmd_status = -ETIMEDOUT;
 		} else {
+			unsigned long now = jiffies;
+
 			reinit_completion(&drvdata->orphan_ack_complete);
 			drvdata->waiting_cmd = CLAW_COMMAND_TYPE_NONE;
 			drvdata->orphan_ack_pending = true;
+			if (index == CLAW_COMMAND_TYPE_SYNC_TO_ROM) {
+				reinit_completion(&drvdata->rom_sync_complete);
+				drvdata->rom_sync_min_ack = now + msecs_to_jiffies(100);
+				drvdata->rom_sync_until = now + msecs_to_jiffies(700) + 1;
+				drvdata->rom_sync_pending = true;
+			} else {
+				drvdata->ack_quiet_until = now + msecs_to_jiffies(35) + 1;
+				drvdata->ack_quiet_pending = true;
+			}
 		}
 	}
 
@@ -640,6 +732,10 @@ static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 	scoped_guard(spinlock_irqsave, &drvdata->cmd_lock) {
 		drvdata->waiting_cmd = CLAW_COMMAND_TYPE_NONE;
 		drvdata->orphan_ack_pending = false;
+		if (!timeout && index == CLAW_COMMAND_TYPE_SYNC_TO_ROM) {
+			drvdata->rom_sync_pending = false;
+			complete_all(&drvdata->rom_sync_complete);
+		}
 	}
 	return ret;
 }
@@ -649,6 +745,47 @@ static int claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
 
+	if (index == CLAW_COMMAND_TYPE_SYNC_TO_ROM)
+		lockdep_assert_held(&drvdata->rom_mutex);
+
+	/*
+	 * Wait outside cfg_mutex for any pending SYNC_TO_ROM flash-commit ACK
+	 * window to settle before issuing WRITE_PROFILE_DATA, so reads and
+	 * mode switches stay unblocked and a delayed ~515-565 ms 0x06 cannot
+	 * complete WRITE_PROFILE_DATA early. Callers of WRITE_PROFILE_DATA
+	 * and SYNC_TO_ROM hold rom_mutex, so no new SYNC_TO_ROM can re-arm
+	 * rom_sync_complete while waiting here.
+	 */
+	if (index == CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA) {
+		unsigned long remaining;
+
+		lockdep_assert_held(&drvdata->rom_mutex);
+
+		scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
+			remaining = claw_ack_window_remaining(drvdata,
+							      &drvdata->rom_sync_pending,
+							      drvdata->rom_sync_until);
+
+		if (remaining) {
+			struct completion *sync = &drvdata->rom_sync_complete;
+			long wret;
+
+			wret = wait_for_completion_interruptible_timeout(sync, remaining);
+			if (wret < 0)
+				return wret;
+
+			scoped_guard(spinlock_irqsave, &drvdata->cmd_lock) {
+				if (wret == 0 ||
+				    !claw_ack_window_remaining(drvdata,
+							       &drvdata->rom_sync_pending,
+							       drvdata->rom_sync_until)) {
+					drvdata->rom_sync_pending = false;
+					complete_all(sync);
+				}
+			}
+		}
+	}
+
 	guard(mutex)(&drvdata->cfg_mutex);
 	return __claw_hw_output_report(hdev, index, data, len, timeout);
 }
@@ -1868,6 +2005,8 @@ static int claw_probe(struct hid_device *hdev, u8 ep)
 	spin_lock_init(&drvdata->rumble_lock);
 	init_completion(&drvdata->orphan_ack_complete);
 	init_completion(&drvdata->send_cmd_complete);
+	init_completion(&drvdata->rom_sync_complete);
+	complete_all(&drvdata->rom_sync_complete);
 	INIT_DELAYED_WORK(&drvdata->cfg_resume, &cfg_resume_fn);
 	INIT_DELAYED_WORK(&drvdata->cfg_setup, &cfg_setup_fn);
 	INIT_DELAYED_WORK(&drvdata->rgb_queue, &claw_rgb_queue_fn);
@@ -1946,6 +2085,8 @@ static void claw_remove(struct hid_device *hdev)
 		smp_store_release(&drvdata->rgb_registered, false);
 	}
 
+	claw_clear_ack_windows(drvdata);
+
 	if (gp_registered)
 		device_remove_group(&hdev->dev, &claw_gamepad_attr_group);
 
@@ -2016,6 +2157,10 @@ static int claw_suspend(struct hid_device *hdev)
 	cancel_delayed_work_sync(&drvdata->cfg_setup);
 	cancel_delayed_work_sync(&drvdata->rgb_queue);
 
+	/* Delayed ACKs across suspend will not arrive after resume. */
+	scoped_guard(mutex, &drvdata->cfg_mutex)
+		claw_clear_ack_windows(drvdata);
+
 	return 0;
 }
 
-- 
2.54.0

