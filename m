Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697778;
	b=YUMX65Lm0m+jBUT2hUdxp3olBHSQw5Ct27sMjzBQp8YTjHCRdCP3pSH2LUmQ1iSS0PZZ
	 24nJlJWUWt/FOFTzlzGgnjrelGkZsroA7f6RHjeU2zFaEYn4p2N9bXFhddhikdmq4hHyM
	 apUWG3tQe36Cex+8/6Q+Su1jmd+AApO7chLl8JD8ca5i4Wit+gtQ856uaqRss4snGNCYp
	 rFnBfxOeJ4rC6bmIC9FV47ZGUtabc1qoA+vgOoDAjrnaeGeYNPkPlOhDJjKapNZGKWu6g
	 5Qh7XF1471251+/KIQ45rW9VBULgdpEvSYErx8zVEIyi0X2kxOefNaPkYteLWjySPZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697778;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:Subject:To:Cc:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=fbx2WORpXwMcxUTVS5qG47vj+Gol6EEphK5cdu+HfYE=;
	b=Qwl9npSNnbFYM6yb3E1j2qItsaublVr4boSJLuB+5ICUgGHFkdZivwHVYc9JGxITNIJF
	 tpiiXu77/CpSKTl4uk/4VWXgrIfEKiGU7Wt5yxDBmA6BBAaupqAueQi3/VbCGoLnwo8zm
	 tMA7840M2+RCMaaEKhraRMAD2JVfaG8pgePuyRYTHmRtz9EjRQAk+cHcxUnS6inNMZ/2E
	 2Xi4NZ0HnmITFWrCB2vXKd+/KgrH5Vc1o4cDnfrGT8Ck/niR3bxlCm2XVqWSKGxMNnhuZ
	 7O20cBaidNaP4IjJtXf8HE8IC326B1giy/qbx/ppxTVmgtKkeKbf+Ao5bZaviwuLXSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=PWOhVG6T;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 630A9606A32F
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 16:29:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 630A9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=PWOhVG6T
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id AF097240106
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 17:29:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1797697774;
	bh=fbx2WORpXwMcxUTVS5qG47vj+Gol6EEphK5cdu+HfYE=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:From:Content-Type:
	 Content-Transfer-Encoding:From;
	b=PWOhVG6TI3Uy9fBYMd03/83FuZWVmTmgqyZ+5VL/zTkbuOvISUqhtgOyywRCgT24K
	 BZCUIzBka5kW1TGADqqwRSYb6uCOnaMLG9NeZw1drmjsu4ywJt1EvCJ+d34IV+VzPH
	 Db32rWPgVMFNMsZzFNpe8pEdUWRYHeus8Y+k4LYZhCYHErlM972kn3wLQmCJsQikaD
	 b5HwEYZ/3hxfPLzVRrV7SUXxlQGrTME1zOKF8dpzIetv9pW003qSWuaIZT7g58abTV
	 NlDlcYjHxduwlRfbaDdqnGLYj3ubqJBaDC8zCpOscxshotd557z5kNHuWjEWVdOq5p
	 mO8Gsg71e17qg==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4js9320dj6z9rxD;
	Sat, 19 Dec 2026 17:29:34 +0100 (CET)
Message-ID: <21a0a663-618c-47a4-bab8-cf54cd6c932b@posteo.de>
Date: Sat, 19 Dec 2026 16:29:34 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v5 0/3] HID: hyperx: add HyperX Cloud Stinger Core
 Wireless + 7.1 support
To: veltoscore@proton.me, Jiri Kosina <jikos@kernel.org>,
 Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org
References: <20261219-hid-hyperx-stinger-v5-0-efea142cfcd5@proton.me>
Content-Language: en-US, de-DE
From: Benjamin Mirko Blume <benjaminblume@posteo.de>
In-Reply-To: <20261219-hid-hyperx-stinger-v5-0-efea142cfcd5@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

Thanks for working on this.

A note on why I am on the To: line: MAINTAINERS lists me for
hid-hyperx only because my original QuadCast 2 patch added that entry.
I contributed the driver as a one-off fix for my own hardware and am not
in a position to review or maintain this series, so please do not wait
for an Acked-by from me.

I am sending a separate patch that drops the HID HYPERX DRIVER entry, so
the driver falls back to the HID CORE LAYER maintainers and linux-input.
If you would like to look after the driver going forward, feel free to
add yourself to MAINTAINERS instead.

Thanks,
Benjamin


Rothschildallee 18, 60389 Frankfurt
Tel: +49 179 200 9747 <tel:+491792009747>
Mail: benjaminblume@posteo.de <mailto:benjaminblume@posteo.de>


Am 19.12.26 um 16:15 schrieb Veltos-Core via B4 Relay:
> This series adds support for the Kingston HyperX Cloud Stinger Core
> Wireless + 7.1 headset (0951:170b) to hid-hyperx.
> 
> Patch 1/3 prepares hid-hyperx for multiple device types by factoring out
> the shared KEY_MICMUTE emission helper and adding device-type dispatch
> with no functional change for the existing QuadCast 2 microphone.
> 
> Patch 2/3 adds basic support for 0951:170b: vendor flip-to-mute reports
> (Report ID 0x65, bit 2) mapped to KEY_MICMUTE, asynchronous wireless
> link reports (Report ID 0x64) wired to usb_set_wireless_status(), and
> filtering for firmware power-off mute and power-on Consumer Control
> glitches.
> 
> Patch 3/3 adds POWER_SUPPLY_TYPE_BATTERY reporting via Report ID 0xff
> feature polling while the headset is connected, along with CONFIG_PM
> suspend/resume support.
> 
> Tested on live 0951:170b hardware (Linux 7.3, x86_64): verified sysfs
> power_supply reporting (capacity, voltage_now, online/offline
> transitions), UPower integration, and PipeWire KEY_MICMUTE toggling.
> 
> Signed-off-by: Veltos-Core <veltoscore@proton.me>
> ---
> Changes in v5:
> - Extract hyperx_stinger_resched_locked() and share it between valid
>    zero-voltage replies and out_resched: so repeated 0 mV non-FULL
>    responses keep discovery_pending set during bounded 2s retries and
>    back off to poll_delay (60s) once HYPERX_STINGER_DISCOVERY_TRIES is
>    exhausted.
> - Keep discovery_pending set when POWER_ON arrives while battery is
>    registered without valid telemetry yet, and recheck discovery_pending
>    on the post-cancel hyperx_suspend() -EBUSY rollback path so runtime
>    autosuspend cannot drop unvalidated battery polls.
> - Only expire mute_pending via boottime timestamps after a real suspend
>    in hyperx_resume(); on -EBUSY rollback in hyperx_suspend(), schedule
>    mute_work with delay 0 when >= 700 ms elapsed while I/O stayed live.
> - Link to v4: https://patch.msgid.link/20261217-hid-hyperx-stinger-v4-0-35f3fdac561e@proton.me
> 
> Changes in v4:
> - Clear stale miss_count and use retry_delay when connected without valid
>    telemetry in out_resched:, and reset discovery_retries to 0 upon
>    exhausting discovery retries so runtime autosuspend is never blocked.
> - Track initial probe/resume discovery via discovery_pending, reject
>    PMSG_IS_AUTO() while pending, clear discovery/retry counters on -ENODEV,
>    and pick retry_delay when aborting autosuspend with !battery_valid.
> - Request asynchronous runtime resume when 0x64 or 0x65 reports arrive
>    after hyperx_suspend(PMSG_AUTO_SUSPEND) before hid_cease_io().
> - Expire pre-sleep mute_pending reports across system sleep using
>    ktime_get_boottime() instead of firing mute_work with delay 0 on wake.
> - Link to v3: https://patch.msgid.link/20261216-hid-hyperx-stinger-v3-0-bcf874e06a1d@proton.me
> 
> Changes in v3:
> - Keep drvdata->connected synchronized with drvdata->battery_valid when
>    0x64 power reports arrive while drvdata->suspended is true, deferring
>    wireless/power_supply notifications until resume (or autosuspend abort).
> - Add bounded discovery retries on transient non-ENODEV errors while
>    drvdata->connected is false during initial probe or post-resume polling.
> - Close the hyperx_suspend() window during cancel_delayed_work_sync() by
>    rechecking mute_pending/power_notify_pending under drvdata->lock,
>    resetting miss_count/discovery_retries across suspend/resume, and
>    returning -EBUSY on PMSG_IS_AUTO() during active retry/debounce.
> - Treat 0 mV readings with non-full charge status as invalid telemetry
>    instead of publishing 0% CRITICAL capacity alongside -ENODATA voltage.
> - Link to v2: https://patch.msgid.link/20261215-hid-hyperx-stinger-v2-0-71c37bbd1e09@proton.me
> 
> Changes in v2:
> - Cancel mute_work and validate a jiffies deadline in
>    hyperx_stinger_mute_work() so stale workers cannot emit KEY_MICMUTE
>    without deferral after unmute or power-off.
> - Initialize USB wireless_status only after hid_hw_open() succeeds in
>    hyperx_probe().
> - Add a power_gen counter, cancel battery_work on power-off, and check
>    removed/suspended before GET_REPORT and notifications so in-flight
>    battery polls cannot overwrite concurrent power or PM transitions.
> - Clear and cancel pending mute work on poll-detected disconnect.
> - Preserve flip-to-mute reports arriving between hid_restart_io() and
>    resume(), and return -EBUSY on runtime autosuspend while a mute
>    debounce is pending.
> - Link to v1: https://patch.msgid.link/20261212-hid-hyperx-stinger-v1-0-f8a97dee9508@proton.me
> 
> ---
> Veltos-Core (3):
>        HID: hyperx: prepare driver for additional HyperX audio devices
>        HID: hyperx: add HyperX Cloud Stinger Core Wireless + 7.1 mute and link status
>        HID: hyperx: add battery reporting for Cloud Stinger Core Wireless + 7.1
> 
>   drivers/hid/Kconfig      |  12 +-
>   drivers/hid/hid-hyperx.c | 884 +++++++++++++++++++++++++++++++++++++++++++++--
>   drivers/hid/hid-ids.h    |   3 +
>   3 files changed, 860 insertions(+), 39 deletions(-)
> ---
> base-commit: 563171caffa85d56de59fdf2141d41c1087df0a9
> change-id: 20261212-hid-hyperx-stinger-1341b91e9c4a
> 
> Best regards,
> --
> Veltos-Core <veltoscore@proton.me>

