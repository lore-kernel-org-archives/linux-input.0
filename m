Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796863413;
	b=jhRKPEW3ovaCgtkKh7W8mURlesQh+gE36wa105DT1GccBXTShLcw8JSJvohjVEGYQufi
	 3BgCboQ1ZXBa1NH/wh77BYjjr3iZNHsN/QTZtc/gFbXYPEHYvoSSSt1lBPKcim5qxTJKH
	 jWhrYa906Qta1UlWsJn86DIhDEDZWEMvNiD3OvnCz2RYF3seamsUnEUBQrI5ZTJbtDX0l
	 lGMAJmLb4AHIAljz8qmvdvMoyNJFg47jdn676N6Jm2L9NQSQxqdBFOxI+/utmotEwlYRq
	 ThcSu66zO4J4fGzE5ywF7SAoHWbysmAeGCbL2nuiCkb1xuk/CcaNqTf4buhF++7Xi8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=I45LPh82vyhQ3aDeKA/k0e/sMvDSZls+kNgk6I9jhiM=;
	b=xYh4Go+PLOIsOzv2dzhXNItP1M5QwCua3QTl1ZtmtNknSrvb4vC/rS3iBYaaTuprWu/z
	 CJk0L1UybrS+613MknVm6dPaueji62nuh+Kr27hxA1APHAMJBuAqURxjeh6rI6SkTXQ0+
	 DT9cYf6FozjFU3Ux8fB4maDkqmrCvJzkDaN6xsn3lQ1aM8wAq1v7qJ8W527Mvk8KkZMS/
	 wxnmfBDVr5xzSZZeFnIip6s5p5JliupOx4sgZ+4uldVV82byhc5UUwai7jBRhKl3qa6ro
	 QPX+jX8WSGkxmnlalRVocBMnJ5Ivq7ucb4IrHK+Cv6GhAHox0CS8S0ucEEyTuzsBWIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r1lLtAeO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11CC3606A31D
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 00:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11CC3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r1lLtAeO
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso2757615ad.0
        for <linux-input@vger.kernel.org>; Wed, 09 Dec 2026 16:43:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796863412; cv=none;
        d=google.com; s=arc-20260327;
        b=Qo1DFeAjfKvRYwP84M+nVt3fyFXa/KsHdf6rZFSYHOKHrtSzmAzkgMx/Cwcegpx9QV
         oMJ13mCydkzKSk1H3JCuPjNZ1KH4HBhEpLHwkM9M9Cs44+aYeT+VppP5COCIXd8j/Ht4
         TnbVUoovmJLTGyT+n3JYhsoqkwG0x708gvrGwpVQUKtj3vEA4rQ5ByUHzRThkjjS7pd8
         DDkpLTvnYQlKh1ueZkaIAI4PyUow+OWiCIRRUd+na5W6SG8FBVbfLMMlT3mxzRExePxg
         KCwHZQsAsUOPvlmWH9H7WCtiQ2OVjIK3PlE7eOf9mXB6WeiNraANeEgGQIiFDBJvWCtn
         dbgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I45LPh82vyhQ3aDeKA/k0e/sMvDSZls+kNgk6I9jhiM=;
        fh=R8+TyFrOaJQU5XwJSCTc6G4IUVaD025YcM8QJO/wveo=;
        b=rFoz4Ksmm4wGC3LwwzSbyEkeUKJfny+FsMaTTuiIeeRkmz0+TPxdRWYHocDYijDqjS
         +/N2ylpi8ZVJIuJ5wCm+ds+rm+ZqNgM64FbbuySAFJP+Php/tIi9fWG563q9/ac707Mq
         2gW6d3q2m/SupVwPUhoJjwK24Uz+hmPjk1vbSuV61d0X2VTLSeamvCMMDhwcvJyDAutt
         zmIXrZobn4INeo8YaejE+/2tyIQsLFs/vMPpBSNj7ev+xJ/rq8tIVYwRNcVO+FB0+uk/
         xFmyICmk0BH/mq0nDlRPB060Adhb75L6Xe0Nz6ZEmL5aT80w5I9+DdVpIQAGULXTkqHj
         7RXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796863412; x=1797468212; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I45LPh82vyhQ3aDeKA/k0e/sMvDSZls+kNgk6I9jhiM=;
        b=r1lLtAeOMnXmZpNAHewgSr3YwkovFYLvi4v2VFqzQHtzhmw/fx7o1VAZ1xleisTP0h
         +PIs9BT9cCwKryJD8FmeMYsSYmCS2ksXeLlRIY0j7VXEOi/3YWS9D3wXWQPE6KSoXtH6
         gJNbCMcHe3lYx2VIWIaGs7iKX9XXT7oZiT+wUCC7n/Uz53nnk2OVACw96uvx3lAmrr3Y
         M7Zi6/5iN+BRNeZD6XzCfS0z/5mBw6ry9umJltUy0UyBRfIv375Jzldt/f31FGFhj2LW
         /Zj8aFeIZiLjuvL2LVZlx0EkzmYpXKwHkf8AWdwkaMI8J0RMMR7Nq48sotp0IxnBRRte
         F1vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796863412; x=1797468212;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I45LPh82vyhQ3aDeKA/k0e/sMvDSZls+kNgk6I9jhiM=;
        b=wcCrqSdnKl80HxfKmuCO0rT+mm+ID/yiPjS5MQc0Uv2jgaT+oqDmBo6C7LQEXDtWlH
         y48K6lrZG1/KViZ/sbkdhWSYSmTill3NBRmRQ2fX8J5THXrBVZS/nFqqJGm56HqOfhWI
         9oWevwd5fEXuR2y9Q9KyIzZ6q740LvllH32jZdPOmqekvwnWu1iNsL0D88mG25mgvVz6
         UEJlQ35Zdnb+9ofk5FeCrkrXgxPfb8pca+9FjSrqC/Pdy5Ewa7vKEh6N0O1E9TZdTfQ+
         WYiSoZSAUqFhnOwm6uYpECnj+BKgHD94DqrSmez4bOReiUkDKcFPh5TS7KHOtAHkV7Ph
         5Giw==
X-Forwarded-Encrypted: i=1; AL+hErHwemHgDGwr03LHJlJ8Ra4E1lr0kTxeDkmIQRc9VD41RJiJWCsNTydnXnBNnBn7XOkXW3ii0nZqJJ5+Zw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGDPI31RycGRXUgolU8mT00TyclZsBJ0suM/9GJUlcy4E7iKvdP
	9IBbVEMRTOPaxSAk72Oniwh1q95kW+WAesz1khQ2HsrXwqx4qWrhR/al/6P6DM1DfxfNzXWXn4m
	E8OvSpMlK7/yQ/BgSb7RQx53OgVCqo+k=
X-Gm-Gg: AZFdTZf/gvZ45wyZ+0ZBeFf1J2XsAUuOi4YlIabjPbcYOgJnBaqd3TvGivZNDP9iiSs
	bY+WVOtOJuHJyx0aKoofpqwSNujrdJm+ZilPpHCt7qBuibXj413A/UaR31MbKJyha9fxtsfvSc5
	mhpsOscvGF1PgUL/4o7RJbWzZameDUT1FLjsjfitnWvca3uADi0DCuIUznR05DWulDprwz1Qbqm
	gccwGJl4uzgR3jqb9loPpaVVwez1cZN7IdPlEqS3NpuwZHofHg5u1IWDk1yXZ2vjhOKtG2lPEOY
	Jfs+NtEvIMjJyZ0cJlkx9z24t16gNjZ2gmf3AkUY+CrBip6cRTdMpkGk4aghXq/e9rHOTkfXA/N
	OXtYoRxcpJfvdmakZK4ooHEmAonjaoP4Kqw1ubQ==
X-Received: by 2002:a17:902:ced1:b0:2f0:436d:bdd3 with SMTP id
 d9443c01a7336-2f45733e4a2mr8045805ad.18.1796863411927; Wed, 09 Dec 2026
 16:43:31 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205062637.84074-1-kenhou@kenhou.net>
In-Reply-To: <20261205062637.84074-1-kenhou@kenhou.net>
From: Derek John Clark <derekjohn.clark@gmail.com>
Date: Wed, 9 Dec 2026 16:43:20 -0800
X-Gm-Features: Aa3M54p2ZkoTJUH3M1YUm4gaHKxe2UftpBkWXrw3z-A2YaAGPKYZuTVQZztdvXM
Message-ID: <CAFqHKTmf4513MudLZH=MmMQzsvxrpH85X3Ndk2dNMkHa8aRVFA@mail.gmail.com>
Subject: Re: [PATCH v5] HID: hid-msi: Guard against delayed 0x06 MCU ACKs
To: Kenhou Iijima <kenhou@kenhou.net>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
	Denis Benato <denis.benato@linux.dev>, Zhouwang Huang <honjow311@gmail.com>, 
	Ana Veto <green.koala2979@fastmail.com>, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 10:26=E2=80=AFPM Kenhou Iijima <kenhou@kenhou.net> w=
rote:
>
> On the MSI Claw handhelds (e.g. 0db0:1901, Claw 8 AI+ fw 2.30 and Claw
> A8 fw 3.13), some timeout-0 commands answer with generic 0x06 ACKs whose
> count and timing vary across commands and firmware versions:
> - SYNC_TO_ROM (0x22) emits an immediate ACK (~4 ms) plus a flash
>   commit ACK ~515-566 ms later on firmware 2.30, or only a single
>   commit ACK at the same offset (observed intermittently on 2.30 and
>   consistently on 3.13); back-to-back SYNC_TO_ROMs within a single
>   commit window can also coalesce into one reply.
> - SWITCH_MODE (0x24) can answer with a second ACK ~13.5-21.5 ms after
>   the command (~4-8 ms after the first), though a follow-up command
>   such as READ_GAMEPAD_MODE or another SWITCH_MODE immediately
>   afterwards suppresses that second ACK.
> - If a timeout-0 command such as SWITCH_MODE is issued while
>   SYNC_TO_ROM is committing to flash, the MCU queues its 0x06 ACKs
>   behind the flash commit and emits them in a ~16 ms burst right after
>   the commit ACK.
>
> Two bugs occur in CLAW_COMMAND_TYPE_ACK when these delayed 0x06 packets
> arrive after timeout-0 returns:
> 1. waiting_cmd only ignores 0x06 when it equals CLAW_COMMAND_TYPE_NONE.
>    If a delayed 0x06 arrives during a read command (e.g.
>    READ_GAMEPAD_MODE after an RGB update), it completes send_cmd_complete
>    early without parsing the read reply, returning stale cached data.
>    Expected delayed ACKs also emit "Got unexpected ACK from MCU" at
>    dev_warn level.
> 2. If a subsequent WRITE_PROFILE_DATA (0x21) executes inside the delayed
>    ACK window of an earlier SYNC_TO_ROM, SWITCH_MODE, or post-commit
>    queued ACK burst, the leftover 0x06 matches waiting_cmd =3D=3D
>    WRITE_PROFILE_DATA and completes the new write prematurely.
>
> Fix both parts without relying on fragile ACK counting:
> - Complete send_cmd_complete on a generic 0x06 ACK only while
>   waiting_cmd =3D=3D CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA, and downgrade
>   leftover 0x06 messages to dev_dbg including waiting_cmd.
> - Track a 35 ms 0x06 quiet window (ack_quiet_until) for non-SYNC_TO_ROM
>   timeout-0 commands and track the SYNC_TO_ROM commit window (700 ms
>   fallback, 100 ms minimum commit threshold) via rom_sync_until,
>   waking waiters through a shared waitqueue (ack_waitq). Wait for
>   active windows only before issuing WRITE_PROFILE_DATA (serialized
>   with SYNC_TO_ROM by rom_mutex) so reads and SWITCH_MODE stay
>   unblocked.
> - Run both waits outside cfg_mutex first so uncontended profile writes
>   never delay concurrent readers; bound each wait to the remainder
>   observed on entry and re-check ack_quiet_until once after acquiring
>   cfg_mutex so a concurrent SWITCH_MODE or RESET_DEVICE can neither
>   race past the quiet window nor starve WRITE_PROFILE_DATA. When a
>   commit-window 0x06 arrives outside an active TX quiet window, mark
>   the ROM sync settled, open a 35 ms quiet window to absorb any queued
>   timeout-0 ACK burst, and wake ack_waitq.
> - Clear and wake both windows via claw_clear_ack_windows() (taking only
>   cmd_lock): in claw_remove(), clear before removing sysfs/LED
>   attributes and before and after cancelling rgb_queue; in
>   claw_suspend(), clear after cancelling delayed work, both before and
>   under cfg_mutex.
>
> Since every 0x06 packet is identical on the wire, a delayed reply that
> lands after the 100 ms commit threshold is indistinguishable from the
> real commit ACK. The 35 ms quiet window opened on such a reply covers
> the observed queued-ACK burst, though this remains a heuristic without
> firmware support.
>
> Note that back-to-back WRITE_PROFILE_DATA stores after SYNC_TO_ROM now
> wait typically ~515-566 ms (up to the 700 ms fallback if no commit ACK
> is seen) for the flash commit window to settle instead of risking
> premature completion; reads and mode switches do not queue behind
> uncontended writes and no writes are dropped.
>
> Fixes: a9517958e828 ("HID: hid-msi: Add MSI Claw configuration driver")
> Reported-by: Derek J. Clark <derekjohn.clark@gmail.com>
> Link: https://lore.kernel.org/r/20261201012506.2313913-1-derekjohn.clark@=
gmail.com
> Signed-off-by: Kenhou Iijima <kenhou@kenhou.net>
> ---
> Changes in v5 (since v4):
> - Snapshot jiffies into a single `now` value and pass it into
>   claw_ack_window_remaining() so the expiry check and remainder
>   subtraction cannot observe two different volatile reads (Derek).
> - Replace rom_sync_complete and the cfg_mutex-held msleep_interruptible()
>   quiet-window loop with a shared waitqueue (ack_waitq) and run both
>   waits in claw_hw_output_report() before acquiring cfg_mutex so
>   uncontended profile writes never delay concurrent readers; bound each
>   claw_wait_ack_window() call to the remainder observed on entry and
>   re-check ack_quiet_until once under cfg_mutex so concurrent
>   SWITCH_MODE or RESET_DEVICE commands can neither race past the quiet
>   window, race with completion reinitialization, nor starve
>   WRITE_PROFILE_DATA (Derek).
> - Call claw_clear_ack_windows() (taking only cmd_lock and waking
>   ack_waitq) before removing sysfs/LED attributes and before and after
>   cancelling rgb_queue in claw_remove(), and both before and under
>   cfg_mutex after cancelling delayed work in claw_suspend(), so active
>   window waiters wake without holding rom_mutex or cfg_mutex (Derek).
> - On a failed timeout-0 transmission, restore any still-live inherited
>   ROM-sync or quiet window without clobbering a concurrent clear or
>   newer IRQ-armed window, comment the "+1 jiffy" deadline rounding, and
>   include <linux/lockdep.h> and <linux/wait.h> explicitly.
> - Update the commit message with Derek's firmware 3.13 measurements on
>   the Claw A8 and rapid SWITCH_MODE behavior, switch Closes: to Link:,
>   and note the post-100 ms stray-reply heuristic limitation.
> - Link to v4: https://lore.kernel.org/r/20261201164931.12935-1-kenhou@ken=
hou.net

Hi Kenhou,

I posted v2 of my series today. It covers the suspend and resume paths
around the command you fixed, and the two sets touch the same code. Could y=
ou
rebase your v5 onto my series and post a v6? There are some conflicts that =
need
to be addressed. My series is at
https://lore.kernel.org/linux-input/cover.1796595081.git.derekjohn.clark@gm=
ail.com/.

Your clears in claw_remove() move to msi_remove(). claw_remove() cancels
rgb_queue after its last clear. A sysfs store still draining at that
point can arm a window again and then wait on it while the device goes
away.

Your clears in claw_suspend() move to msi_suspend(), one before the call
and one after. My set rewrites claw_remove() and claw_suspend() in full,
so neither has a free line left for new code. msi_remove() and
msi_suspend() are untouched by my patches.

A removing latch under cmd_lock stops commands once teardown starts. It
sits at the top of __claw_hw_output_report(), just above the orphan ack
check. Without it the mode switch in gamepad_mode_store() and
mkeys_function_store() can still arm a window during unbind.

The commit window test in claw_raw_event() also gains an upper bound. It
now checks rom_sync_until as well as rom_sync_min_ack. A commit ACK that
never arrives gets dropped when the window expires, instead of letting a
later unrelated 0x06 settle it.

One thing to expect once both sets are in. commit_store() flushes the RGB
work item and then takes rom_mutex. A commit already waiting for its
flash window holds rom_mutex for up to 700 ms, so a second commit can
block for that long.

Below is a rebased version of your patch that applies clean my local LLM pu=
t
together. I compiled and ran it locally but it is worth looking over again.

Thanks,
Derek


---
diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 83b0d02..16c0bea 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -21,9 +21,11 @@
 #include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/hid.h>
+#include <linux/jiffies.h>
 #include <linux/kobject.h>
 #include <linux/led-class-multicolor.h>
 #include <linux/leds.h>
+#include <linux/lockdep.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/pm.h>
@@ -32,6 +34,7 @@
 #include <linux/types.h>
 #include <linux/unaligned.h>
 #include <linux/usb.h>
+#include <linux/wait.h>
 #include <linux/workqueue.h>

 #include "hid-ids.h"
@@ -334,6 +337,13 @@ struct claw_drvdata {
  enum claw_profile_ack_pending profile_pending;
  struct completion orphan_ack_complete;
  struct completion send_cmd_complete;
+ wait_queue_head_t ack_waitq;
+ unsigned long rom_sync_min_ack; /* earliest jiffies for commit ACK */
+ unsigned long rom_sync_until; /* SYNC_TO_ROM delayed ACK deadline */
+ unsigned long ack_quiet_until; /* quiet deadline before profile write */
+ bool rom_sync_pending; /* guarded by cmd_lock */
+ bool ack_quiet_pending; /* guarded by cmd_lock */
+ bool removing; /* guarded by cmd_lock */
  struct delayed_work cfg_resume;
  struct delayed_work cfg_setup;
  spinlock_t registration_lock; /* Lock for registration read/write */
@@ -495,10 +505,36 @@ static int claw_profile_event(struct
claw_drvdata *drvdata, struct claw_command_
  return 0;
 }

+static unsigned long claw_ack_window_remaining(struct claw_drvdata *drvdat=
a,
+       bool *pending, unsigned long until,
+       unsigned long now)
+{
+ lockdep_assert_held(&drvdata->cmd_lock);
+
+ if (!*pending)
+ return 0;
+
+ if (time_before(now, until))
+ return until - now;
+
+ *pending =3D false;
+ return 0;
+}
+
+static void claw_clear_ack_windows(struct claw_drvdata *drvdata)
+{
+ scoped_guard(spinlock_irqsave, &drvdata->cmd_lock) {
+ drvdata->rom_sync_pending =3D false;
+ drvdata->ack_quiet_pending =3D false;
+ wake_up_all(&drvdata->ack_waitq);
+ }
+}
+
 static int claw_raw_event(struct claw_drvdata *drvdata, struct
hid_report *report,
   u8 *data, int size)
 {
  struct claw_command_report *cmd_rep;
+ unsigned long now;
  int ret =3D 0;

  if (size !=3D CLAW_PACKET_SIZE)
@@ -534,14 +570,49 @@ static int claw_raw_event(struct claw_drvdata
*drvdata, struct hid_report *repor

  break;
  case CLAW_COMMAND_TYPE_ACK:
+ /*
+ * SYNC_TO_ROM can emit an immediate ACK (~4 ms) and a flash
+ * commit ACK (~515-566 ms), or only the commit ACK. Once a
+ * commit-window 0x06 arrives outside an active TX quiet
+ * window, mark the ROM sync settled and open a 35 ms quiet
+ * window to absorb any timeout-0 ACKs (e.g. SWITCH_MODE)
+ * that the MCU queued behind the flash commit. A reply past
+ * rom_sync_until is not this commit's ACK, so the window is
+ * dropped instead of settled.
+ */
+ now =3D jiffies;
+ if (!claw_ack_window_remaining(drvdata,
+       &drvdata->ack_quiet_pending,
+       drvdata->ack_quiet_until, now) &&
+    claw_ack_window_remaining(drvdata,
+      &drvdata->rom_sync_pending,
+      drvdata->rom_sync_until, now) &&
+    time_after_eq(now, drvdata->rom_sync_min_ack)) {
+ drvdata->rom_sync_pending =3D false;
+ /* +1 jiffy so the window never expires early */
+ drvdata->ack_quiet_until =3D now + msecs_to_jiffies(35) + 1;
+ drvdata->ack_quiet_pending =3D true;
+ wake_up_all(&drvdata->ack_waitq);
+ }
+
  if (drvdata->orphan_ack_pending) {
  drvdata->orphan_ack_pending =3D false;
  complete(&drvdata->orphan_ack_complete);
  break;
  }

- if (drvdata->waiting_cmd =3D=3D CLAW_COMMAND_TYPE_NONE) {
- dev_warn(&drvdata->hdev->dev, "Got unexpected ACK from MCU, ignoring\n");
+ if (drvdata->waiting_cmd !=3D CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA) {
+ /*
+ * Only WRITE_PROFILE_DATA waits for a generic 0x06 ACK;
+ * reads wait for their own ACK command type. Delayed
+ * 0x06 ACKs from SYNC_TO_ROM (~515-566 ms) or
+ * SWITCH_MODE (~13.5-21.5 ms) arrive after timeout-0
+ * returns and must not complete an in-flight read
+ * early.
+ */
+ dev_dbg(&drvdata->hdev->dev,
+ "Got unexpected ACK from MCU, ignoring (waiting CMD: %x)\n",
+ drvdata->waiting_cmd);
  break;
  }

@@ -571,6 +642,44 @@ static int msi_raw_event(struct hid_device *hdev,
struct hid_report *report,
  return claw_raw_event(drvdata, report, data, size);
 }

+static bool claw_ack_window_done(struct claw_drvdata *drvdata,
+ bool *pending, unsigned long *until)
+{
+ scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
+ return !claw_ack_window_remaining(drvdata, pending,
+  *until, jiffies);
+}
+
+/*
+ * Wait at most once for the window remainder observed on entry. Callers
+ * holding the serializing mutex (rom_mutex for rom_sync, cfg_mutex +
+ * rom_mutex for the final ack_quiet check) cannot see the window re-armed
+ * while sleeping; the opportunistic pre-cfg_mutex ack_quiet check must no=
t
+ * chase re-arms or continuous SWITCH_MODE stores could starve the writer.
+ */
+static int claw_wait_ack_window(struct claw_drvdata *drvdata,
+ bool *pending, unsigned long *until)
+{
+ unsigned long remaining;
+ long wret;
+
+ scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
+ remaining =3D claw_ack_window_remaining(drvdata, pending,
+      *until, jiffies);
+ if (!remaining)
+ return 0;
+
+ wret =3D wait_event_interruptible_timeout(drvdata->ack_waitq,
+ claw_ack_window_done(drvdata,
+     pending,
+     until),
+ remaining);
+ if (wret < 0)
+ return wret;
+
+ return 0;
+}
+
 /* Caller must hold drvdata->cfg_mutex. */
 static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *=
data,
    size_t len, unsigned int timeout)
@@ -578,12 +687,23 @@ static int __claw_hw_output_report(struct
hid_device *hdev, u8 index, u8 *data,
  unsigned char *dmabuf __free(kfree) =3D NULL;
  u8 header[] =3D { CLAW_OUTPUT_REPORT_ID, 0, 0, 0x3c, index };
  struct claw_drvdata *drvdata =3D hid_get_drvdata(hdev);
+ unsigned long prev_rom_min_ack =3D 0, prev_rom_until =3D 0;
+ unsigned long prev_quiet_until =3D 0, quiet_deadline =3D 0;
  size_t header_size =3D ARRAY_SIZE(header);
+ unsigned long rom_deadline =3D 0;
+ bool prev_quiet_pending =3D false;
+ bool prev_rom_pending =3D false;
  bool orphaned;
  int ret;

  lockdep_assert_held(&drvdata->cfg_mutex);

+ /* No command may arm an ACK window or reach the MCU during teardown */
+ scoped_guard(spinlock_irqsave, &drvdata->cmd_lock) {
+ if (drvdata->removing)
+ return -ENODEV;
+ }
+
  if (drvdata->suspended)
  return -EBUSY;

@@ -616,9 +736,40 @@ static int __claw_hw_output_report(struct
hid_device *hdev, u8 index, u8 *data,
  drvdata->waiting_cmd =3D index;
  drvdata->cmd_status =3D -ETIMEDOUT;
  } else {
+ unsigned long now =3D jiffies;
+
  reinit_completion(&drvdata->orphan_ack_complete);
  drvdata->waiting_cmd =3D CLAW_COMMAND_TYPE_NONE;
  drvdata->orphan_ack_pending =3D true;
+ if (index =3D=3D CLAW_COMMAND_TYPE_SYNC_TO_ROM) {
+ bool *rp =3D &drvdata->rom_sync_pending;
+
+ prev_rom_pending =3D
+ claw_ack_window_remaining(drvdata, rp,
+  drvdata->rom_sync_until,
+  now) !=3D 0;
+ prev_rom_min_ack =3D drvdata->rom_sync_min_ack;
+ prev_rom_until =3D drvdata->rom_sync_until;
+ /* +1 jiffy so the window never expires early */
+ rom_deadline =3D now + msecs_to_jiffies(700) + 1;
+ drvdata->rom_sync_min_ack =3D now + msecs_to_jiffies(100);
+ drvdata->rom_sync_until =3D rom_deadline;
+ drvdata->rom_sync_pending =3D true;
+ } else {
+ /* +1 jiffy so the window never expires early */
+ unsigned long deadline =3D now + msecs_to_jiffies(35) + 1;
+ bool *qp =3D &drvdata->ack_quiet_pending;
+
+ prev_quiet_pending =3D
+ claw_ack_window_remaining(drvdata, qp,
+  drvdata->ack_quiet_until,
+  now) !=3D 0;
+ prev_quiet_until =3D drvdata->ack_quiet_until;
+ if (!prev_quiet_pending || time_after(deadline, prev_quiet_until))
+ drvdata->ack_quiet_until =3D deadline;
+ quiet_deadline =3D drvdata->ack_quiet_until;
+ drvdata->ack_quiet_pending =3D true;
+ }
  }
  }

@@ -652,6 +803,33 @@ static int __claw_hw_output_report(struct
hid_device *hdev, u8 index, u8 *data,
  scoped_guard(spinlock_irqsave, &drvdata->cmd_lock) {
  drvdata->waiting_cmd =3D CLAW_COMMAND_TYPE_NONE;
  drvdata->orphan_ack_pending =3D false;
+ if (!timeout) {
+ if (index =3D=3D CLAW_COMMAND_TYPE_SYNC_TO_ROM) {
+ if (drvdata->rom_sync_pending &&
+    drvdata->rom_sync_until =3D=3D rom_deadline) {
+ drvdata->rom_sync_min_ack =3D prev_rom_min_ack;
+ drvdata->rom_sync_until =3D prev_rom_until;
+ if (!claw_ack_window_remaining(drvdata,
+       &prev_rom_pending,
+       prev_rom_until,
+       jiffies)) {
+ drvdata->rom_sync_pending =3D false;
+ wake_up_all(&drvdata->ack_waitq);
+ }
+ }
+ } else if (drvdata->ack_quiet_pending &&
+   drvdata->ack_quiet_until =3D=3D quiet_deadline) {
+ /* Restore the quiet window this command inherited. */
+ drvdata->ack_quiet_until =3D prev_quiet_until;
+ if (!claw_ack_window_remaining(drvdata,
+       &prev_quiet_pending,
+       prev_quiet_until,
+       jiffies)) {
+ drvdata->ack_quiet_pending =3D false;
+ wake_up_all(&drvdata->ack_waitq);
+ }
+ }
+ }
  }
  return ret;
 }
@@ -660,6 +838,46 @@ static int claw_hw_output_report(struct
hid_device *hdev, u8 index, u8 *data,
  size_t len, unsigned int timeout)
 {
  struct claw_drvdata *drvdata =3D hid_get_drvdata(hdev);
+ int ret;
+
+ if (index =3D=3D CLAW_COMMAND_TYPE_SYNC_TO_ROM)
+ lockdep_assert_held(&drvdata->rom_mutex);
+
+ /*
+ * Drain any pending SYNC_TO_ROM flash-commit ACK window (~515-566 ms)
+ * outside cfg_mutex before issuing WRITE_PROFILE_DATA, so reads and
+ * mode switches never queue behind the flash commit. Callers of
+ * WRITE_PROFILE_DATA and SYNC_TO_ROM hold rom_mutex, so no new
+ * SYNC_TO_ROM can re-arm rom_sync_until while waiting here.
+ *
+ * Then wait for any 35 ms 0x06 quiet window (from SWITCH_MODE,
+ * RESET_DEVICE, or a post-commit queued ACK burst) outside cfg_mutex
+ * first so uncontended writes never delay concurrent readers; if
+ * another command armed a fresh quiet window before we acquired
+ * cfg_mutex, finish that bounded <=3D 35 ms wait under cfg_mutex so
+ * continuous mode switches cannot starve WRITE_PROFILE_DATA.
+ */
+ if (index =3D=3D CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA) {
+ lockdep_assert_held(&drvdata->rom_mutex);
+
+ ret =3D claw_wait_ack_window(drvdata, &drvdata->rom_sync_pending,
+   &drvdata->rom_sync_until);
+ if (ret)
+ return ret;
+
+ ret =3D claw_wait_ack_window(drvdata, &drvdata->ack_quiet_pending,
+   &drvdata->ack_quiet_until);
+ if (ret)
+ return ret;
+
+ guard(mutex)(&drvdata->cfg_mutex);
+ ret =3D claw_wait_ack_window(drvdata, &drvdata->ack_quiet_pending,
+   &drvdata->ack_quiet_until);
+ if (ret)
+ return ret;
+
+ return __claw_hw_output_report(hdev, index, data, len, timeout);
+ }

  guard(mutex)(&drvdata->cfg_mutex);
  return __claw_hw_output_report(hdev, index, data, len, timeout);
@@ -2046,6 +2264,7 @@ static int claw_probe(struct hid_device *hdev, u8 ep)
  spin_lock_init(&drvdata->rumble_lock);
  init_completion(&drvdata->orphan_ack_complete);
  init_completion(&drvdata->send_cmd_complete);
+ init_waitqueue_head(&drvdata->ack_waitq);
  INIT_DELAYED_WORK(&drvdata->cfg_resume, &cfg_resume_fn);
  INIT_DELAYED_WORK(&drvdata->cfg_setup, &cfg_setup_fn);
  INIT_DELAYED_WORK(&drvdata->rgb_queue, &claw_rgb_queue_fn);
@@ -2140,6 +2359,7 @@ static void claw_remove(struct hid_device *hdev)

 static void msi_remove(struct hid_device *hdev)
 {
+ struct claw_drvdata *drvdata =3D hid_get_drvdata(hdev);
  int ret;
  u8 ep;

@@ -2149,8 +2369,19 @@ static void msi_remove(struct hid_device *hdev)
  goto hw_stop;

  ep =3D ret;
- if (ep =3D=3D CLAW_XINPUT_CFG_INTF_IN || ep =3D=3D CLAW_DINPUT_CFG_INTF_I=
N)
+ if (ep =3D=3D CLAW_XINPUT_CFG_INTF_IN || ep =3D=3D CLAW_DINPUT_CFG_INTF_I=
N) {
+ if (drvdata) {
+ /*
+ * Block commands before claw_remove() drains the work
+ * items, so a store still draining cannot arm a window and
+ * wait on it during teardown.
+ */
+ scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
+ drvdata->removing =3D true;
+ claw_clear_ack_windows(drvdata);
+ }
  claw_remove(hdev);
+ }

 hw_stop:
  hid_hw_stop(hdev);
@@ -2242,6 +2473,7 @@ static int claw_suspend(struct hid_device *hdev)

 static int msi_suspend(struct hid_device *hdev, pm_message_t msg)
 {
+ struct claw_drvdata *drvdata =3D hid_get_drvdata(hdev);
  int ret;
  u8 ep;

@@ -2251,8 +2483,17 @@ static int msi_suspend(struct hid_device *hdev,
pm_message_t msg)
  return 0;

  ep =3D ret;
- if (ep =3D=3D CLAW_XINPUT_CFG_INTF_IN || ep =3D=3D CLAW_DINPUT_CFG_INTF_I=
N)
+ if (ep =3D=3D CLAW_XINPUT_CFG_INTF_IN || ep =3D=3D CLAW_DINPUT_CFG_INTF_I=
N) {
+ if (drvdata) {
+ /* Wake window waiters before claw_suspend() drains the work items */
+ claw_clear_ack_windows(drvdata);
+ ret =3D claw_suspend(hdev);
+ /* A store can arm a window between the clear and the suspend gate */
+ claw_clear_ack_windows(drvdata);
+ return ret;
+ }
  return claw_suspend(hdev);
+ }

  return 0;
 }


>  drivers/hid/hid-msi.c | 227 +++++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 225 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index 23d731f700..611cd224f3 100644
> --- a/drivers/hid/hid-msi.c
> +++ b/drivers/hid/hid-msi.c
> @@ -21,9 +21,11 @@
>  #include <linux/delay.h>
>  #include <linux/device.h>
>  #include <linux/hid.h>
> +#include <linux/jiffies.h>
>  #include <linux/kobject.h>
>  #include <linux/led-class-multicolor.h>
>  #include <linux/leds.h>
> +#include <linux/lockdep.h>
>  #include <linux/module.h>
>  #include <linux/mutex.h>
>  #include <linux/pm.h>
> @@ -32,6 +34,7 @@
>  #include <linux/types.h>
>  #include <linux/unaligned.h>
>  #include <linux/usb.h>
> +#include <linux/wait.h>
>  #include <linux/workqueue.h>
>
>  #include "hid-ids.h"
> @@ -332,6 +335,12 @@ struct claw_drvdata {
>         enum claw_profile_ack_pending profile_pending;
>         struct completion orphan_ack_complete;
>         struct completion send_cmd_complete;
> +       wait_queue_head_t ack_waitq;
> +       unsigned long rom_sync_min_ack; /* earliest jiffies for commit AC=
K */
> +       unsigned long rom_sync_until; /* SYNC_TO_ROM delayed ACK deadline=
 */
> +       unsigned long ack_quiet_until; /* quiet deadline before profile w=
rite */
> +       bool rom_sync_pending; /* guarded by cmd_lock */
> +       bool ack_quiet_pending; /* guarded by cmd_lock */
>         struct delayed_work cfg_resume;
>         struct delayed_work cfg_setup;
>         spinlock_t registration_lock; /* Lock for registration read/write=
 */
> @@ -486,10 +495,36 @@ static int claw_profile_event(struct claw_drvdata *=
drvdata, struct claw_command_
>         return 0;
>  }
>
> +static unsigned long claw_ack_window_remaining(struct claw_drvdata *drvd=
ata,
> +                                              bool *pending, unsigned lo=
ng until,
> +                                              unsigned long now)
> +{
> +       lockdep_assert_held(&drvdata->cmd_lock);
> +
> +       if (!*pending)
> +               return 0;
> +
> +       if (time_before(now, until))
> +               return until - now;
> +
> +       *pending =3D false;
> +       return 0;
> +}
> +
> +static void claw_clear_ack_windows(struct claw_drvdata *drvdata)
> +{
> +       scoped_guard(spinlock_irqsave, &drvdata->cmd_lock) {
> +               drvdata->rom_sync_pending =3D false;
> +               drvdata->ack_quiet_pending =3D false;
> +               wake_up_all(&drvdata->ack_waitq);
> +       }
> +}
> +
>  static int claw_raw_event(struct claw_drvdata *drvdata, struct hid_repor=
t *report,
>                           u8 *data, int size)
>  {
>         struct claw_command_report *cmd_rep;
> +       unsigned long now;
>         int ret =3D 0;
>
>         if (size !=3D CLAW_PACKET_SIZE)
> @@ -525,14 +560,45 @@ static int claw_raw_event(struct claw_drvdata *drvd=
ata, struct hid_report *repor
>
>                 break;
>         case CLAW_COMMAND_TYPE_ACK:
> +               /*
> +                * SYNC_TO_ROM can emit an immediate ACK (~4 ms) and a fl=
ash
> +                * commit ACK (~515-566 ms), or only the commit ACK. Once=
 a
> +                * commit-window 0x06 arrives outside an active TX quiet
> +                * window, mark the ROM sync settled and open a 35 ms qui=
et
> +                * window to absorb any timeout-0 ACKs (e.g. SWITCH_MODE)
> +                * that the MCU queued behind the flash commit.
> +                */
> +               now =3D jiffies;
> +               if (!claw_ack_window_remaining(drvdata,
> +                                              &drvdata->ack_quiet_pendin=
g,
> +                                              drvdata->ack_quiet_until, =
now) &&
> +                   drvdata->rom_sync_pending &&
> +                   time_after_eq(now, drvdata->rom_sync_min_ack)) {
> +                       drvdata->rom_sync_pending =3D false;
> +                       /* +1 jiffy so the window never expires early */
> +                       drvdata->ack_quiet_until =3D now + msecs_to_jiffi=
es(35) + 1;
> +                       drvdata->ack_quiet_pending =3D true;
> +                       wake_up_all(&drvdata->ack_waitq);
> +               }
> +
>                 if (drvdata->orphan_ack_pending) {
>                         drvdata->orphan_ack_pending =3D false;
>                         complete(&drvdata->orphan_ack_complete);
>                         break;
>                 }
>
> -               if (drvdata->waiting_cmd =3D=3D CLAW_COMMAND_TYPE_NONE) {
> -                       dev_warn(&drvdata->hdev->dev, "Got unexpected ACK=
 from MCU, ignoring\n");
> +               if (drvdata->waiting_cmd !=3D CLAW_COMMAND_TYPE_WRITE_PRO=
FILE_DATA) {
> +                       /*
> +                        * Only WRITE_PROFILE_DATA waits for a generic 0x=
06 ACK;
> +                        * reads wait for their own ACK command type. Del=
ayed
> +                        * 0x06 ACKs from SYNC_TO_ROM (~515-566 ms) or
> +                        * SWITCH_MODE (~13.5-21.5 ms) arrive after timeo=
ut-0
> +                        * returns and must not complete an in-flight rea=
d
> +                        * early.
> +                        */
> +                       dev_dbg(&drvdata->hdev->dev,
> +                               "Got unexpected ACK from MCU, ignoring (w=
aiting CMD: %x)\n",
> +                               drvdata->waiting_cmd);
>                         break;
>                 }
>
> @@ -562,6 +628,44 @@ static int msi_raw_event(struct hid_device *hdev, st=
ruct hid_report *report,
>         return claw_raw_event(drvdata, report, data, size);
>  }
>
> +static bool claw_ack_window_done(struct claw_drvdata *drvdata,
> +                                bool *pending, unsigned long *until)
> +{
> +       scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
> +               return !claw_ack_window_remaining(drvdata, pending,
> +                                                 *until, jiffies);
> +}
> +
> +/*
> + * Wait at most once for the window remainder observed on entry. Callers
> + * holding the serializing mutex (rom_mutex for rom_sync, cfg_mutex +
> + * rom_mutex for the final ack_quiet check) cannot see the window re-arm=
ed
> + * while sleeping; the opportunistic pre-cfg_mutex ack_quiet check must =
not
> + * chase re-arms or continuous SWITCH_MODE stores could starve the write=
r.
> + */
> +static int claw_wait_ack_window(struct claw_drvdata *drvdata,
> +                               bool *pending, unsigned long *until)
> +{
> +       unsigned long remaining;
> +       long wret;
> +
> +       scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
> +               remaining =3D claw_ack_window_remaining(drvdata, pending,
> +                                                     *until, jiffies);
> +       if (!remaining)
> +               return 0;
> +
> +       wret =3D wait_event_interruptible_timeout(drvdata->ack_waitq,
> +                                               claw_ack_window_done(drvd=
ata,
> +                                                                    pend=
ing,
> +                                                                    unti=
l),
> +                                               remaining);
> +       if (wret < 0)
> +               return wret;
> +
> +       return 0;
> +}
> +
>  /* Caller must hold drvdata->cfg_mutex. */
>  static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8=
 *data,
>                                    size_t len, unsigned int timeout)
> @@ -569,7 +673,12 @@ static int __claw_hw_output_report(struct hid_device=
 *hdev, u8 index, u8 *data,
>         unsigned char *dmabuf __free(kfree) =3D NULL;
>         u8 header[] =3D { CLAW_OUTPUT_REPORT_ID, 0, 0, 0x3c, index };
>         struct claw_drvdata *drvdata =3D hid_get_drvdata(hdev);
> +       unsigned long prev_rom_min_ack =3D 0, prev_rom_until =3D 0;
> +       unsigned long prev_quiet_until =3D 0, quiet_deadline =3D 0;
>         size_t header_size =3D ARRAY_SIZE(header);
> +       unsigned long rom_deadline =3D 0;
> +       bool prev_quiet_pending =3D false;
> +       bool prev_rom_pending =3D false;
>         bool orphaned;
>         int ret;
>
> @@ -604,9 +713,40 @@ static int __claw_hw_output_report(struct hid_device=
 *hdev, u8 index, u8 *data,
>                         drvdata->waiting_cmd =3D index;
>                         drvdata->cmd_status =3D -ETIMEDOUT;
>                 } else {
> +                       unsigned long now =3D jiffies;
> +
>                         reinit_completion(&drvdata->orphan_ack_complete);
>                         drvdata->waiting_cmd =3D CLAW_COMMAND_TYPE_NONE;
>                         drvdata->orphan_ack_pending =3D true;
> +                       if (index =3D=3D CLAW_COMMAND_TYPE_SYNC_TO_ROM) {
> +                               bool *rp =3D &drvdata->rom_sync_pending;
> +
> +                               prev_rom_pending =3D
> +                                       claw_ack_window_remaining(drvdata=
, rp,
> +                                                                 drvdata=
->rom_sync_until,
> +                                                                 now) !=
=3D 0;
> +                               prev_rom_min_ack =3D drvdata->rom_sync_mi=
n_ack;
> +                               prev_rom_until =3D drvdata->rom_sync_unti=
l;
> +                               /* +1 jiffy so the window never expires e=
arly */
> +                               rom_deadline =3D now + msecs_to_jiffies(7=
00) + 1;
> +                               drvdata->rom_sync_min_ack =3D now + msecs=
_to_jiffies(100);
> +                               drvdata->rom_sync_until =3D rom_deadline;
> +                               drvdata->rom_sync_pending =3D true;
> +                       } else {
> +                               /* +1 jiffy so the window never expires e=
arly */
> +                               unsigned long deadline =3D now + msecs_to=
_jiffies(35) + 1;
> +                               bool *qp =3D &drvdata->ack_quiet_pending;
> +
> +                               prev_quiet_pending =3D
> +                                       claw_ack_window_remaining(drvdata=
, qp,
> +                                                                 drvdata=
->ack_quiet_until,
> +                                                                 now) !=
=3D 0;
> +                               prev_quiet_until =3D drvdata->ack_quiet_u=
ntil;
> +                               if (!prev_quiet_pending || time_after(dea=
dline, prev_quiet_until))
> +                                       drvdata->ack_quiet_until =3D dead=
line;
> +                               quiet_deadline =3D drvdata->ack_quiet_unt=
il;
> +                               drvdata->ack_quiet_pending =3D true;
> +                       }
>                 }
>         }
>
> @@ -640,6 +780,33 @@ static int __claw_hw_output_report(struct hid_device=
 *hdev, u8 index, u8 *data,
>         scoped_guard(spinlock_irqsave, &drvdata->cmd_lock) {
>                 drvdata->waiting_cmd =3D CLAW_COMMAND_TYPE_NONE;
>                 drvdata->orphan_ack_pending =3D false;
> +               if (!timeout) {
> +                       if (index =3D=3D CLAW_COMMAND_TYPE_SYNC_TO_ROM) {
> +                               if (drvdata->rom_sync_pending &&
> +                                   drvdata->rom_sync_until =3D=3D rom_de=
adline) {
> +                                       drvdata->rom_sync_min_ack =3D pre=
v_rom_min_ack;
> +                                       drvdata->rom_sync_until =3D prev_=
rom_until;
> +                                       if (!claw_ack_window_remaining(dr=
vdata,
> +                                                                      &p=
rev_rom_pending,
> +                                                                      pr=
ev_rom_until,
> +                                                                      ji=
ffies)) {
> +                                               drvdata->rom_sync_pending=
 =3D false;
> +                                               wake_up_all(&drvdata->ack=
_waitq);
> +                                       }
> +                               }
> +                       } else if (drvdata->ack_quiet_pending &&
> +                                  drvdata->ack_quiet_until =3D=3D quiet_=
deadline) {
> +                               /* Restore the quiet window this command =
inherited. */
> +                               drvdata->ack_quiet_until =3D prev_quiet_u=
ntil;
> +                               if (!claw_ack_window_remaining(drvdata,
> +                                                              &prev_quie=
t_pending,
> +                                                              prev_quiet=
_until,
> +                                                              jiffies)) =
{
> +                                       drvdata->ack_quiet_pending =3D fa=
lse;
> +                                       wake_up_all(&drvdata->ack_waitq);
> +                               }
> +                       }
> +               }
>         }
>         return ret;
>  }
> @@ -648,6 +815,46 @@ static int claw_hw_output_report(struct hid_device *=
hdev, u8 index, u8 *data,
>                                  size_t len, unsigned int timeout)
>  {
>         struct claw_drvdata *drvdata =3D hid_get_drvdata(hdev);
> +       int ret;
> +
> +       if (index =3D=3D CLAW_COMMAND_TYPE_SYNC_TO_ROM)
> +               lockdep_assert_held(&drvdata->rom_mutex);
> +
> +       /*
> +        * Drain any pending SYNC_TO_ROM flash-commit ACK window (~515-56=
6 ms)
> +        * outside cfg_mutex before issuing WRITE_PROFILE_DATA, so reads =
and
> +        * mode switches never queue behind the flash commit. Callers of
> +        * WRITE_PROFILE_DATA and SYNC_TO_ROM hold rom_mutex, so no new
> +        * SYNC_TO_ROM can re-arm rom_sync_until while waiting here.
> +        *
> +        * Then wait for any 35 ms 0x06 quiet window (from SWITCH_MODE,
> +        * RESET_DEVICE, or a post-commit queued ACK burst) outside cfg_m=
utex
> +        * first so uncontended writes never delay concurrent readers; if
> +        * another command armed a fresh quiet window before we acquired
> +        * cfg_mutex, finish that bounded <=3D 35 ms wait under cfg_mutex=
 so
> +        * continuous mode switches cannot starve WRITE_PROFILE_DATA.
> +        */
> +       if (index =3D=3D CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA) {
> +               lockdep_assert_held(&drvdata->rom_mutex);
> +
> +               ret =3D claw_wait_ack_window(drvdata, &drvdata->rom_sync_=
pending,
> +                                          &drvdata->rom_sync_until);
> +               if (ret)
> +                       return ret;
> +
> +               ret =3D claw_wait_ack_window(drvdata, &drvdata->ack_quiet=
_pending,
> +                                          &drvdata->ack_quiet_until);
> +               if (ret)
> +                       return ret;
> +
> +               guard(mutex)(&drvdata->cfg_mutex);
> +               ret =3D claw_wait_ack_window(drvdata, &drvdata->ack_quiet=
_pending,
> +                                          &drvdata->ack_quiet_until);
> +               if (ret)
> +                       return ret;
> +
> +               return __claw_hw_output_report(hdev, index, data, len, ti=
meout);
> +       }
>
>         guard(mutex)(&drvdata->cfg_mutex);
>         return __claw_hw_output_report(hdev, index, data, len, timeout);
> @@ -1868,6 +2075,7 @@ static int claw_probe(struct hid_device *hdev, u8 e=
p)
>         spin_lock_init(&drvdata->rumble_lock);
>         init_completion(&drvdata->orphan_ack_complete);
>         init_completion(&drvdata->send_cmd_complete);
> +       init_waitqueue_head(&drvdata->ack_waitq);
>         INIT_DELAYED_WORK(&drvdata->cfg_resume, &cfg_resume_fn);
>         INIT_DELAYED_WORK(&drvdata->cfg_setup, &cfg_setup_fn);
>         INIT_DELAYED_WORK(&drvdata->rgb_queue, &claw_rgb_queue_fn);
> @@ -1946,6 +2154,8 @@ static void claw_remove(struct hid_device *hdev)
>                 smp_store_release(&drvdata->rgb_registered, false);
>         }
>
> +       claw_clear_ack_windows(drvdata);
> +
>         if (gp_registered)
>                 device_remove_group(&hdev->dev, &claw_gamepad_attr_group)=
;
>
> @@ -1953,7 +2163,11 @@ static void claw_remove(struct hid_device *hdev)
>                 device_remove_group(drvdata->led_mc.led_cdev.dev, &claw_r=
gb_attr_group);
>                 led_classdev_multicolor_unregister(&drvdata->led_mc);
>         }
> +
> +       /* Wake rgb_queue as well if a draining sysfs store re-armed a wi=
ndow. */
> +       claw_clear_ack_windows(drvdata);
>         cancel_delayed_work_sync(&drvdata->rgb_queue);
> +       claw_clear_ack_windows(drvdata);
>
>         hid_hw_close(hdev);
>  }
> @@ -2016,6 +2230,15 @@ static int claw_suspend(struct hid_device *hdev)
>         cancel_delayed_work_sync(&drvdata->cfg_setup);
>         cancel_delayed_work_sync(&drvdata->rgb_queue);
>
> +       /*
> +        * Delayed ACKs across suspend will not arrive after resume. Clea=
r
> +        * windows before taking cfg_mutex so any active window waiter wa=
kes
> +        * first, then clear again under cfg_mutex.
> +        */
> +       claw_clear_ack_windows(drvdata);
> +       scoped_guard(mutex, &drvdata->cfg_mutex)
> +               claw_clear_ack_windows(drvdata);
> +
>         return 0;
>  }
>
> --
> 2.56.0
>
