Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977746;
	b=l1rovBXkxPVsLPSot3kllLON8zY+xQwuaobRaUsjBsddl4eHKtmHB1ewYt44MwQ6IYLX
	 bPDIjca9rwyjURO4SwPUuiA8p+UPQx0OYblaLS5LJlaIm6mvNCzFQZtNj3zpUrr5eFO/k
	 ZRz+1XHG6sKVqhFnNlrkIYlZwdeun52+lKohkBChNdlQGQPpCQS/R3lg3n5UBCsCj3VsQ
	 n20H1zCctx/DxfnOznlFAk1NySYJJ5vnNtxIC+/QskU6a1nacr77y27tm/W6ZW+R/QCT1
	 RSM5CxmhueFPL4nLeLM0KlKAcbK4bMKEGO37R0dlo6p98sSNMekT6Y5n8BDN2soxtCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BW/kJbwBVcza1IbeVzIKLHNFQWu0BP+fOobfkX1q2EY=;
	b=UjSEu0tLXSBB+J1Z1CBbkXgG6EpyqHXNuvty1wfeeIrPzGVBSV2DPbK2NibrY16ruoGw
	 /Pzxl5HP8yJNTbNOk1odw+5uGXavJoeKy68RDqzk9DaK8eiOwV18HhrA5qk59G0rVfNIU
	 cSNRpuF9PrRReABKI2wCpUut/cHAHGi9owjHfDnLaKfSlbMtdyqqKljoYYUuQnnfRdMcU
	 aACxGyU1Fp7aJMgnMM4vZBK5aIA1aN3WUYHosX7SSAHXqztRc+6bYtj2jHo8IwBJviNlO
	 Mt9gRh6sCUoqD+xgiUhRS0qKV/UroLBpJqkAountAhy2W2PTH5GMcQqY0SfXeR78SJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kenhou.net;
	spf=none smtp.mailfrom=kenhou.net;
	dkim=pass header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rkYcIib+;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B518606A31D
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 08:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B518606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kenhou.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=kenhou.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rkYcIib+
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b3ae17c535so35846c88.2
        for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 00:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kenhou-net.20260707.gappssmtp.com; s=20260707; t=1796977744; x=1797582544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BW/kJbwBVcza1IbeVzIKLHNFQWu0BP+fOobfkX1q2EY=;
        b=rkYcIib+SCLuuOYorQBharYNeQtv94AuoKsEORepV7y/3BiiH62WW+xZQ+NqvB5Zhb
         KU07nI2MCu/0G0E70/Qt6aFEgxsE9hAyuKmiI7QTa1UX/bB8hgrAxJHf2O+4UGgd0YHm
         +ri8lyaoQuCDvove14TKuhQqCNHrMpmausZBzJWkWPJGbF1Bda04Q1VrpPjFMl/YXgMf
         taCfhI4YO9ozAv19zMRpSBP/wIZQylmpqJ+rq3Rc+3VfXLm4dDD9cQEF3rrsUaMXPIy6
         WnF9f5HS3cuPXXHApKB12fr/NQol3AW+JwcWsXPILiBzRoU2r08hshCtuh4NmD905O1v
         tKTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977744; x=1797582544;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BW/kJbwBVcza1IbeVzIKLHNFQWu0BP+fOobfkX1q2EY=;
        b=UfpRBp1z9XDu8J6rFW27Pp9bPloJxmL3atkW1aBO7jeJhXsMoD59pw17LTtqZr+UeL
         R30xa+OUole3rRDP64MlcaIJH4SrS8vdytaBbTIPQjCES7zMfvoxtPDCefbQOlJso/Rc
         nBqtS7VcybuTCWaGJ7dCVabvt/D1PoOB93dsZElXnUSdrt//im6uwvO9GhUxIYFkYUwj
         u0wLWL2K+bG/HAI4p9lt6lqPrwJ2OxfE38tgDQSiO+vd+f+gVCCLuS+kFFPexY2PNZS8
         1Rgr+HE4Eb2f/cfNnD3/qarh5qmQDs1U7znvzZjtWGOvf9bPoqGs1xsd1pmZ/qcsuMND
         M7ww==
X-Forwarded-Encrypted: i=1; AL+hErFCH2nVGC+TDX/jF8Ei/39Z8zoCiSjY9EA/KB5kH9Gzssbv4LR3a00RFwQQc2b0wp0NW5h8jp+xHRMOZg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEsmfEana5E3WxQ45Rlu0sXLL4NZeo8S6qzQLA9yrtP0gZoos8C
	BMmrYt6kZQTsINiL+JjOONNxQq41xIj3DYHQ+lj9JpOGnHLIK86Ube6iH6NOS1TRlQs=
X-Gm-Gg: AZFdTZfSI/09JgV0nu5acVrNATe8spTNxaIPMmSVA/eHRBt/sx0N4Si8enDXDx3kKpd
	9OPS+Yt6Y9SlZ3/RkCVlwB5w1uvM874cwulIrM51b+pG2dP0pFatE7iqElM1vF7qvro+gBgAneU
	WGsKhU0t83axPckyCC0lVzuxVeZg6eufJrSlNF7oS1wbSLKC9PEofn/4sQ0OlXaKAqtJ7bcIOoF
	WdhSFl+gYQYa0rYTe9NiYPkU44uArpgrwGlAVi1warO2/AmZekmOpCAhJGlipzHVPmfHE5pc6l9
	zsfA2zdDv9VnlGWlFhy5cvzE2oH/nQqUtFPEoZqUieLFVUt5GQFh55u1ajDlp/kLG/0ZcbsnUZp
	Y4syL5X2TwIu4Ma1ADf/IYyQSFpI3DPZpd8pMJuDIEHaFRQAm4MFZCGv5XYTFybGfcEreR+4Vbi
	7HL9xaBoL0wnBxAy+2Ri9srJ8gNAvK+njh3pFzHMo4o4lno7c2NMHRn858eoqiDJNOzze00jGgu
	86u9sYlf7KhWOIUrrXPaNtqpKINkl+JLGkCJ0mOHqg0FG77v7UlJcp/Z8niH6WVHe4fZD3HThJ8
	VlxNgg5ZMIYBXhD5goFbhFKFPf49yhBjmPlBp+5O1hr9HRSHffg7igzgfYKo81sTCgZL5/ZasON
	w6AvBtmLeoWVrjssOEv6biOAT58nF
X-Received: by 2002:a05:7300:c7cb:b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-389e36008e0mr2337109eec.2.1796977743822;
        Fri, 11 Dec 2026 00:29:03 -0800 (PST)
Received: from z790m.tailf09bb7.ts.net ([2400:4051:e0c3:e700:1bbc:29cf:b948:2943])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7767b2esm3508610eec.11.2026.12.11.00.29.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:29:02 -0800 (PST)
From: Kenhou Iijima <kenhou@kenhou.net>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	"Derek J . Clark" <derekjohn.clark@gmail.com>
Cc: Denis Benato <denis.benato@linux.dev>,
	Zhouwang Huang <honjow311@gmail.com>,
	Ana Veto <green.koala2979@fastmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6] HID: hid-msi: Guard against delayed 0x06 MCU ACKs
Date: Fri, 11 Dec 2026 17:28:59 +0900
Message-ID: <20261211082859.97967-1-kenhou@kenhou.net>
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

On the MSI Claw handhelds (e.g. 0db0:1901, Claw 8 AI+ fw 2.30 and Claw
A8 fw 3.13), some timeout-0 commands answer with generic 0x06 ACKs whose
count and timing vary across commands and firmware versions:
- SYNC_TO_ROM (0x22) emits an immediate ACK (~4 ms) plus a flash
  commit ACK ~556-566 ms later on firmware 2.30, or only a single
  commit ACK at the same offset (observed intermittently on 2.30 and
  consistently on 3.13); back-to-back SYNC_TO_ROMs within a single
  commit window can also coalesce into one reply.
- SWITCH_MODE (0x24) can answer with a second ACK up to ~21.5 ms after
  the command (~15-21 ms on firmware 2.30; 13.5 ms and 21.5 ms for the
  two ACKs on 3.13), though a follow-up command such as
  READ_GAMEPAD_MODE or another SWITCH_MODE immediately afterwards
  suppresses that second ACK.
- If a timeout-0 command such as SWITCH_MODE is issued while
  SYNC_TO_ROM is committing to flash, the MCU queues its 0x06 ACKs
  behind the flash commit and emits them in a ~16 ms burst right after
  the commit ACK.

Two bugs occur in CLAW_COMMAND_TYPE_ACK when these delayed 0x06 packets
arrive after timeout-0 returns:
1. waiting_cmd only ignores 0x06 when it equals CLAW_COMMAND_TYPE_NONE.
   If a delayed 0x06 arrives during a read command (e.g.
   READ_GAMEPAD_MODE shortly after a commit or a mode switch), it
   completes send_cmd_complete early without parsing the read reply,
   returning stale cached data. Expected delayed ACKs also emit "Got
   unexpected ACK from MCU" at dev_warn level.
2. If a subsequent WRITE_PROFILE_DATA (0x21) executes inside the delayed
   ACK window of an earlier SYNC_TO_ROM, SWITCH_MODE, or post-commit
   queued ACK burst, the leftover 0x06 matches waiting_cmd ==
   WRITE_PROFILE_DATA and completes the new write prematurely.

Counting ACKs cannot fix this, since the firmware does not send a fixed
number of them. Track time windows instead:
- Complete send_cmd_complete on a generic 0x06 only while waiting_cmd
  is WRITE_PROFILE_DATA, and log any other 0x06 at dev_dbg level.
- Once a timeout-0 command is out, open an ACK window for it: a quiet
  window for SWITCH_MODE and RESET_DEVICE, or a 700 ms commit window
  for SYNC_TO_ROM. The quiet window closes once no 0x06 has arrived for
  35 ms, so it covers a burst of any length. The first 0x06 that lands
  in the commit window from about 100 ms after the command on, outside
  a quiet window, is taken as the commit ACK. It closes the commit
  window and opens a quiet window for the ACKs queued behind the
  commit. If no commit ACK arrives, the commit window expires.
- Before sending WRITE_PROFILE_DATA, wait for both windows to close.
  Before sending SYNC_TO_ROM, wait for the previous commit window, so
  that an earlier commit's ACK cannot close the window of a later one.
  Only these two commands wait, and both hold rom_mutex, so the commit
  window cannot be re-armed during the wait. The waits run before
  cfg_mutex is taken, with one exception: a profile write follows a
  quiet window that a burst keeps open for up to 700 ms, then checks
  it once more under cfg_mutex, since a mode switch can re-arm it
  until then; there it allows up to one extra 35 ms quiet window so a
  racing mode switch's own delayed 0x06 ACK can settle instead of
  causing a spurious -EBUSY. A wait whose bound runs out with its
  window still open fails with -EBUSY instead of sending into the
  window.
- Keep the deadlines in 64-bit jiffies. Windows are closed lazily, so a
  32-bit deadline left pending for 2^31 jiffies would wrap and make an
  old window look open again.
- Make a command that is waiting on a window give up with -EBUSY from
  the start of suspend until resume, and with -ENODEV once unbind has
  started. Do not send a timeout-0 command at all once either has
  started, so it cannot arm a window that then stays pending across
  suspend or unbind. Waking a waiter to send would put it inside the
  window it was waiting out. Letting it sleep would stall suspend,
  which takes rom_mutex, or unbind, which waits for sysfs stores to
  drain, for as long as the window stays open. The window waits are
  interruptible: a signal ends one with -ERESTARTSYS, and a profile
  write that finds a signal pending fails before it is sent, rather
  than going out and then failing its reply wait. That includes the
  freezer's signal at system suspend.

Every 0x06 packet is identical on the wire, so a stray reply that lands
after the 100 ms mark cannot be told apart from the commit ACK. If one
arrives well before the real commit ACK, the commit window closes early,
and the real ACK or the burst behind it can later complete a profile
write. The same applies across two commits: a stray that closes the
first commit's window early lets the second commit go out at once, and
the first commit's real ACK can then land in the second window and
close it. No such stray reply showed up in the firmware measurements
this is based on (the v5 investigations on the Claw hardware), but this
remains a heuristic without firmware support.

Profile writes and commits now wait instead of risking an early
completion, and a store whose write does not go through returns an
error. A profile write right after a commit waits for the commit ACK,
typically ~560 ms, and then until the ACKs queued behind the commit
have stopped for 35 ms; without a recognised commit ACK it waits out
the full 700 ms window instead. A second commit waits for the first
one's window, and a write queued behind the second commit then waits
for that one too. Since commit_store() flushes the RGB work item and
then takes rom_mutex, a commit can also wait behind a profile write
that is itself waiting. Sysfs reads and mode switches wait only when a
mode switch or reset races with a profile write, and then for at most
two quiet windows. Windows count from when the command has gone out.
All of these are nominal lengths: jiffies rounding and timer
granularity can stretch a wait that runs out by a few ticks, and the
700 ms commit window by up to about an eighth.

Fixes: a9517958e828 ("HID: hid-msi: Add MSI Claw configuration driver")
Suggested-by: Derek J. Clark <derekjohn.clark@gmail.com>
Reported-by: Derek J. Clark <derekjohn.clark@gmail.com>
Link: https://lore.kernel.org/r/20261201012506.2313913-1-derekjohn.clark@gmail.com
Signed-off-by: Kenhou Iijima <kenhou@kenhou.net>
---
Changes in v6 (since v5):
- Rebased on top of Derek J. Clark's hid-msi v2 series
  (https://lore.kernel.org/linux-input/cover.1796595081.git.derekjohn.clark@gmail.com/).
- Replace window clearing in claw_remove()/claw_suspend() with
  removing/suspending abort flags set from msi_remove()/msi_suspend()
  and checked both in claw_wait_ack_window() and in
  __claw_hw_output_report() for timeout-0 commands, so suspend/unbind
  cannot stall on a window wait or wake a waiter into an open window.
- Store window deadlines in 64-bit jiffies (u64) to avoid 32-bit wrap.
- Add upper bound to the commit-ACK check in claw_raw_event() (Derek),
  serialize SYNC_TO_ROM against a prior commit window, arm windows only
  after a successful send, and use a sliding 35 ms quiet window (with
  up to one extra 35 ms extension under cfg_mutex so a racing
  SWITCH_MODE's own delayed 0x06 ACK does not trigger a spurious
  -EBUSY).
- Fail with -ERESTARTSYS before sending WRITE_PROFILE_DATA if a signal
  is already pending, and fail with -EBUSY if a window wait bound
  expires while the window is still open.
- Update fw 2.30 commit-ACK timing to ~556-566 ms based on N=35
  hardware measurements on MSI Claw 8 AI+ (558.57-563.89 ms).
- Link to v5: https://lore.kernel.org/r/20261205062637.84074-1-kenhou@kenhou.net

 drivers/hid/hid-msi.c | 329 ++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 318 insertions(+), 11 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 83b0d02f7844..a48bed81bb5d 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -21,17 +21,22 @@
 #include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/hid.h>
+#include <linux/jiffies.h>
 #include <linux/kobject.h>
 #include <linux/led-class-multicolor.h>
 #include <linux/leds.h>
+#include <linux/lockdep.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/pm.h>
+#include <linux/sched/signal.h>
 #include <linux/spinlock.h>
 #include <linux/sysfs.h>
 #include <linux/types.h>
 #include <linux/unaligned.h>
 #include <linux/usb.h>
+#include <linux/wait.h>
 #include <linux/workqueue.h>
 
 #include "hid-ids.h"
@@ -43,6 +48,16 @@
 
 #define CLAW_PACKET_SIZE	64
 
+/*
+ * Generic 0x06 ACK windows, see claw_hw_output_report(). A timeout-0
+ * command can still be answered after it returns: SWITCH_MODE up to
+ * ~21.5 ms later, SYNC_TO_ROM with a flash commit ACK ~556-566 ms later.
+ * The quiet window closes once no 0x06 has arrived for CLAW_ACK_QUIET_MS.
+ */
+#define CLAW_ACK_QUIET_MS		35
+#define CLAW_ROM_SYNC_MIN_ACK_MS	100
+#define CLAW_ROM_SYNC_MAX_MS		700
+
 #define CLAW_DINPUT_CFG_INTF_IN	0x82
 #define CLAW_XINPUT_CFG_INTF_IN	0x83
 
@@ -334,6 +349,14 @@ struct claw_drvdata {
 	enum claw_profile_ack_pending profile_pending;
 	struct completion orphan_ack_complete;
 	struct completion send_cmd_complete;
+	wait_queue_head_t ack_waitq; /* Woken when an ACK window wait can end */
+	u64 rom_sync_min_ack; /* jiffies_64 before which no 0x06 is the commit ACK */
+	u64 rom_sync_until; /* jiffies_64 deadline of the SYNC_TO_ROM window */
+	u64 ack_quiet_until; /* jiffies_64 deadline of the 0x06 quiet window */
+	bool rom_sync_pending; /* guarded by cmd_lock */
+	bool ack_quiet_pending; /* guarded by cmd_lock */
+	bool suspending; /* guarded by cmd_lock, set from msi_suspend() to resume */
+	bool removing; /* guarded by cmd_lock, set once msi_remove() starts */
 	struct delayed_work cfg_resume;
 	struct delayed_work cfg_setup;
 	spinlock_t registration_lock; /* Lock for registration read/write */
@@ -495,10 +518,47 @@ static int claw_profile_event(struct claw_drvdata *drvdata, struct claw_command_
 	return 0;
 }
 
+/*
+ * Return the jiffies left in an ACK window, or 0 if it is not open. A window
+ * found expired is closed here, so windows never need a timer. Deadlines are
+ * 64-bit and a window is never longer than CLAW_ROM_SYNC_MAX_MS, so a window
+ * left pending for any length of time cannot look open again.
+ */
+static unsigned long claw_ack_window_remaining(struct claw_drvdata *drvdata,
+					       bool *pending, u64 until, u64 now)
+{
+	lockdep_assert_held(&drvdata->cmd_lock);
+
+	if (!*pending)
+		return 0;
+
+	if (time_before64(now, until))
+		return min_t(u64, until - now,
+			     msecs_to_jiffies(CLAW_ROM_SYNC_MAX_MS) + 1);
+
+	*pending = false;
+	return 0;
+}
+
+/* Open or extend, never shorten, the 0x06 quiet window. */
+static void claw_arm_ack_quiet(struct claw_drvdata *drvdata, u64 from)
+{
+	/* +1 so the window cannot close before CLAW_ACK_QUIET_MS has passed */
+	u64 until = from + msecs_to_jiffies(CLAW_ACK_QUIET_MS) + 1;
+
+	lockdep_assert_held(&drvdata->cmd_lock);
+
+	if (!drvdata->ack_quiet_pending ||
+	    time_after64(until, drvdata->ack_quiet_until))
+		drvdata->ack_quiet_until = until;
+	drvdata->ack_quiet_pending = true;
+}
+
 static int claw_raw_event(struct claw_drvdata *drvdata, struct hid_report *report,
 			  u8 *data, int size)
 {
 	struct claw_command_report *cmd_rep;
+	u64 now;
 	int ret = 0;
 
 	if (size != CLAW_PACKET_SIZE)
@@ -534,14 +594,44 @@ static int claw_raw_event(struct claw_drvdata *drvdata, struct hid_report *repor
 
 		break;
 	case CLAW_COMMAND_TYPE_ACK:
+		/*
+		 * Every 0x06 looks the same. One that lands in an open quiet
+		 * window is part of a burst, so keep the window open until
+		 * the burst is over. Otherwise take one that lands inside an
+		 * open SYNC_TO_ROM window, from CLAW_ROM_SYNC_MIN_ACK_MS after
+		 * the command on, as the flash commit ACK: close the commit
+		 * window and open a quiet window for the ACKs the MCU queued
+		 * behind the commit. A commit ACK that never arrives lets the
+		 * window expire instead.
+		 */
+		now = get_jiffies_64();
+		if (claw_ack_window_remaining(drvdata, &drvdata->ack_quiet_pending,
+					      drvdata->ack_quiet_until, now)) {
+			claw_arm_ack_quiet(drvdata, now);
+		} else if (claw_ack_window_remaining(drvdata, &drvdata->rom_sync_pending,
+						     drvdata->rom_sync_until, now) &&
+			   time_after_eq64(now, drvdata->rom_sync_min_ack)) {
+			drvdata->rom_sync_pending = false;
+			claw_arm_ack_quiet(drvdata, now);
+			wake_up_all(&drvdata->ack_waitq);
+		}
+
 		if (drvdata->orphan_ack_pending) {
 			drvdata->orphan_ack_pending = false;
 			complete(&drvdata->orphan_ack_complete);
 			break;
 		}
 
-		if (drvdata->waiting_cmd == CLAW_COMMAND_TYPE_NONE) {
-			dev_warn(&drvdata->hdev->dev, "Got unexpected ACK from MCU, ignoring\n");
+		/*
+		 * Reads complete on their own reply type, so only
+		 * WRITE_PROFILE_DATA waits for a generic 0x06. Anything else
+		 * is a late ACK to an earlier timeout-0 command and must not
+		 * complete a read early.
+		 */
+		if (drvdata->waiting_cmd != CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA) {
+			dev_dbg(&drvdata->hdev->dev,
+				"Got unexpected ACK from MCU, ignoring (waiting CMD: %x)\n",
+				drvdata->waiting_cmd);
 			break;
 		}
 
@@ -571,6 +661,115 @@ static int msi_raw_event(struct hid_device *hdev, struct hid_report *report,
 	return claw_raw_event(drvdata, report, data, size);
 }
 
+/*
+ * Open the window for the 0x06 ACKs a timeout-0 command may still send
+ * after it returns. Arm only once the command is out, so a failed send
+ * leaves no window behind, and count from then, so a send that was slow
+ * to go out does not shorten the window. cfg_mutex is held from the send
+ * to here, so no WRITE_PROFILE_DATA can go out in between.
+ */
+static void claw_arm_ack_window(struct claw_drvdata *drvdata, u8 index)
+{
+	u64 now = get_jiffies_64();
+
+	lockdep_assert_held(&drvdata->cmd_lock);
+
+	if (index != CLAW_COMMAND_TYPE_SYNC_TO_ROM) {
+		claw_arm_ack_quiet(drvdata, now);
+		return;
+	}
+
+	/* +1 so no 0x06 can match before CLAW_ROM_SYNC_MIN_ACK_MS has passed */
+	drvdata->rom_sync_min_ack = now +
+		msecs_to_jiffies(CLAW_ROM_SYNC_MIN_ACK_MS) + 1;
+	/* +1 so the window cannot close before CLAW_ROM_SYNC_MAX_MS has passed */
+	drvdata->rom_sync_until = now + msecs_to_jiffies(CLAW_ROM_SYNC_MAX_MS) + 1;
+	drvdata->rom_sync_pending = true;
+}
+
+/*
+ * Window waits hold rom_mutex, and from a sysfs store they keep the store
+ * from returning. Suspend needs rom_mutex and unbind waits for stores to
+ * drain, so once either has started a wait gives up instead.
+ */
+static int claw_ack_wait_aborted(struct claw_drvdata *drvdata)
+{
+	lockdep_assert_held(&drvdata->cmd_lock);
+
+	if (drvdata->removing)
+		return -ENODEV;
+	if (drvdata->suspending)
+		return -EBUSY;
+	return 0;
+}
+
+static void claw_abort_ack_waits(struct claw_drvdata *drvdata, bool *reason)
+{
+	guard(spinlock_irqsave)(&drvdata->cmd_lock);
+	*reason = true;
+	wake_up_all(&drvdata->ack_waitq);
+}
+
+static bool claw_removing(struct claw_drvdata *drvdata)
+{
+	guard(spinlock_irqsave)(&drvdata->cmd_lock);
+	return drvdata->removing;
+}
+
+static bool claw_ack_wait_done(struct claw_drvdata *drvdata, bool *pending,
+			       const u64 *until)
+{
+	guard(spinlock_irqsave)(&drvdata->cmd_lock);
+
+	return claw_ack_wait_aborted(drvdata) ||
+	       !claw_ack_window_remaining(drvdata, pending, *until,
+					  get_jiffies_64());
+}
+
+/*
+ * Sleep until an open ACK window closes, following a window that moves out
+ * meanwhile for at most @extend_ms past the deadline seen on entry. A wait
+ * that runs out with the window still open fails with -EBUSY, so a caller
+ * never sends into the window it was waiting out; see
+ * claw_hw_output_report() for why each caller's bound is enough.
+ */
+static int claw_wait_ack_window(struct claw_drvdata *drvdata, bool *pending,
+				const u64 *until, unsigned int extend_ms)
+{
+	bool have_give_up = false;
+	unsigned long timeout;
+	u64 give_up = 0, now;
+	long ret;
+
+	for (;;) {
+		scoped_guard(spinlock_irqsave, &drvdata->cmd_lock) {
+			now = get_jiffies_64();
+			timeout = claw_ack_window_remaining(drvdata, pending,
+							    *until, now);
+			if (!timeout)
+				return 0;
+
+			ret = claw_ack_wait_aborted(drvdata);
+			if (ret)
+				return ret;
+
+			if (!have_give_up) {
+				give_up = *until + msecs_to_jiffies(extend_ms);
+				have_give_up = true;
+			}
+			if (!time_before64(now, give_up))
+				return -EBUSY;
+		}
+
+		timeout = min_t(u64, timeout, give_up - now);
+		ret = wait_event_interruptible_timeout(drvdata->ack_waitq,
+						       claw_ack_wait_done(drvdata, pending, until),
+						       timeout);
+		if (ret < 0)
+			return ret;
+	}
+}
+
 /* Caller must hold drvdata->cfg_mutex. */
 static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 				   size_t len, unsigned int timeout)
@@ -587,10 +786,19 @@ static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 	if (drvdata->suspended)
 		return -EBUSY;
 
-	/* If expecting an orphan ack, hold next event until MCU has time to clear it */
-	scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
+	/*
+	 * A timeout-0 command would arm an ACK window; refuse it once
+	 * suspend or unbind has started (covers direct callers like
+	 * claw_switch_mode() as well as claw_hw_output_report()).
+	 */
+	scoped_guard(spinlock_irqsave, &drvdata->cmd_lock) {
+		if (!timeout) {
+			ret = claw_ack_wait_aborted(drvdata);
+			if (ret)
+				return ret;
+		}
 		orphaned = drvdata->orphan_ack_pending;
-
+	}
 	if (orphaned) {
 		wait_for_completion_timeout(&drvdata->orphan_ack_complete, msecs_to_jiffies(25));
 		scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
@@ -616,6 +824,9 @@ static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 			drvdata->waiting_cmd = index;
 			drvdata->cmd_status = -ETIMEDOUT;
 		} else {
+			ret = claw_ack_wait_aborted(drvdata);
+			if (ret)
+				return ret;
 			reinit_completion(&drvdata->orphan_ack_complete);
 			drvdata->waiting_cmd = CLAW_COMMAND_TYPE_NONE;
 			drvdata->orphan_ack_pending = true;
@@ -643,8 +854,11 @@ static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 			goto err;
 	}
 
-	scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->cmd_lock) {
 		drvdata->waiting_cmd = CLAW_COMMAND_TYPE_NONE;
+		if (!timeout)
+			claw_arm_ack_window(drvdata, index);
+	}
 
 	return ret;
 
@@ -660,8 +874,64 @@ static int claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 				 size_t len, unsigned int timeout)
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
+	int ret;
+
+	/*
+	 * Waits run before taking cfg_mutex so reads do not queue behind
+	 * them. Every WRITE_PROFILE_DATA and SYNC_TO_ROM caller holds
+	 * rom_mutex, so the commit window cannot be re-armed during the wait.
+	 *
+	 * A SYNC_TO_ROM waits for the previous commit window too. Otherwise
+	 * the earlier commit's ACK could land in the new window and close it
+	 * while the MCU still owes an ACK for the new commit.
+	 */
+	if (index == CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA ||
+	    index == CLAW_COMMAND_TYPE_SYNC_TO_ROM) {
+		lockdep_assert_held(&drvdata->rom_mutex);
+
+		ret = claw_wait_ack_window(drvdata, &drvdata->rom_sync_pending,
+					   &drvdata->rom_sync_until, 0);
+		if (ret)
+			return ret;
+	}
+
+	if (index != CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA) {
+		guard(mutex)(&drvdata->cfg_mutex);
+		return __claw_hw_output_report(hdev, index, data, len, timeout);
+	}
+
+	/*
+	 * A 0x06 still owed by an earlier timeout-0 command would complete
+	 * this write before the MCU has taken it, so the quiet window must be
+	 * closed too. Follow it while a burst keeps it open, up to
+	 * CLAW_ROM_SYNC_MAX_MS past where it stood. A mode switch or reset can
+	 * re-arm it before cfg_mutex is taken, so check it once more under
+	 * cfg_mutex, where no new command can. Allow up to one extra
+	 * CLAW_ACK_QUIET_MS extension there so a racing SWITCH_MODE's own
+	 * delayed 0x06 ACK (~13.5-21.5 ms) can settle instead of causing a
+	 * spurious -EBUSY, while still bounding reader contention and failing
+	 * with -EBUSY if an external stream keeps the window open past that.
+	 */
+	ret = claw_wait_ack_window(drvdata, &drvdata->ack_quiet_pending,
+				   &drvdata->ack_quiet_until, CLAW_ROM_SYNC_MAX_MS);
+	if (ret)
+		return ret;
 
 	guard(mutex)(&drvdata->cfg_mutex);
+	ret = claw_wait_ack_window(drvdata, &drvdata->ack_quiet_pending,
+				   &drvdata->ack_quiet_until, CLAW_ACK_QUIET_MS);
+	if (ret)
+		return ret;
+
+	/*
+	 * A signal that is already pending, such as the freezer's at system
+	 * suspend, would fail the wait for the reply right after the write
+	 * went out. Fail before the write goes out instead, rather than report
+	 * a failure for a write the MCU has taken.
+	 */
+	if (signal_pending(current))
+		return -ERESTARTSYS;
+
 	return __claw_hw_output_report(hdev, index, data, len, timeout);
 }
 
@@ -1558,6 +1828,9 @@ static void claw_rgb_queue_fn(struct work_struct *work)
 	}
 
 	ret = claw_apply_rgb_state(drvdata);
+	/* An ACK window wait gives up with -ENODEV once unbind has started */
+	if (ret == -ENODEV && claw_removing(drvdata))
+		return;
 	if (ret && ret != -EBUSY)
 		dev_err(&drvdata->hdev->dev, "Failed to apply RGB state: %d\n", ret);
 }
@@ -2046,6 +2319,7 @@ static int claw_probe(struct hid_device *hdev, u8 ep)
 	spin_lock_init(&drvdata->rumble_lock);
 	init_completion(&drvdata->orphan_ack_complete);
 	init_completion(&drvdata->send_cmd_complete);
+	init_waitqueue_head(&drvdata->ack_waitq);
 	INIT_DELAYED_WORK(&drvdata->cfg_resume, &cfg_resume_fn);
 	INIT_DELAYED_WORK(&drvdata->cfg_setup, &cfg_setup_fn);
 	INIT_DELAYED_WORK(&drvdata->rgb_queue, &claw_rgb_queue_fn);
@@ -2140,6 +2414,7 @@ static void claw_remove(struct hid_device *hdev)
 
 static void msi_remove(struct hid_device *hdev)
 {
+	struct claw_drvdata *drvdata;
 	int ret;
 	u8 ep;
 
@@ -2149,8 +2424,14 @@ static void msi_remove(struct hid_device *hdev)
 		goto hw_stop;
 
 	ep = ret;
-	if (ep == CLAW_XINPUT_CFG_INTF_IN || ep == CLAW_DINPUT_CFG_INTF_IN)
+	if (ep == CLAW_XINPUT_CFG_INTF_IN || ep == CLAW_DINPUT_CFG_INTF_IN) {
+		/* Before claw_remove() waits for the sysfs stores to drain */
+		drvdata = hid_get_drvdata(hdev);
+		if (drvdata)
+			claw_abort_ack_waits(drvdata, &drvdata->removing);
+
 		claw_remove(hdev);
+	}
 
 hw_stop:
 	hid_hw_stop(hdev);
@@ -2176,6 +2457,7 @@ static int claw_resume(struct hid_device *hdev, bool resync)
 
 static int msi_resume_common(struct hid_device *hdev, bool resync)
 {
+	struct claw_drvdata *drvdata;
 	int ret;
 	u8 ep;
 
@@ -2185,8 +2467,15 @@ static int msi_resume_common(struct hid_device *hdev, bool resync)
 		return 0;
 
 	ep = ret;
-	if (ep == CLAW_XINPUT_CFG_INTF_IN || ep == CLAW_DINPUT_CFG_INTF_IN)
+	if (ep == CLAW_XINPUT_CFG_INTF_IN || ep == CLAW_DINPUT_CFG_INTF_IN) {
+		drvdata = hid_get_drvdata(hdev);
+		if (drvdata) {
+			guard(spinlock_irqsave)(&drvdata->cmd_lock);
+			drvdata->suspending = false;
+		}
+
 		return claw_resume(hdev, resync);
+	}
 
 	return 0;
 }
@@ -2242,6 +2531,7 @@ static int claw_suspend(struct hid_device *hdev)
 
 static int msi_suspend(struct hid_device *hdev, pm_message_t msg)
 {
+	struct claw_drvdata *drvdata;
 	int ret;
 	u8 ep;
 
@@ -2251,10 +2541,27 @@ static int msi_suspend(struct hid_device *hdev, pm_message_t msg)
 		return 0;
 
 	ep = ret;
-	if (ep == CLAW_XINPUT_CFG_INTF_IN || ep == CLAW_DINPUT_CFG_INTF_IN)
-		return claw_suspend(hdev);
+	if (ep != CLAW_XINPUT_CFG_INTF_IN && ep != CLAW_DINPUT_CFG_INTF_IN)
+		return 0;
 
-	return 0;
+	drvdata = hid_get_drvdata(hdev);
+	if (!drvdata)
+		return -ENODEV;
+
+	/*
+	 * Before claw_suspend() takes rom_mutex. Cleared again on resume; a
+	 * window still open then simply runs out.
+	 */
+	claw_abort_ack_waits(drvdata, &drvdata->suspending);
+
+	ret = claw_suspend(hdev);
+	if (ret) {
+		/* A failed suspend is not resumed, so do not stay latched */
+		guard(spinlock_irqsave)(&drvdata->cmd_lock);
+		drvdata->suspending = false;
+	}
+
+	return ret;
 }
 
 static const struct hid_device_id msi_devices[] = {
-- 
2.54.0

