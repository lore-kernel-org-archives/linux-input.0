Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954208;
	b=fEtTmnM3D0dAZNfeyWU1v6e42Ng/mWuFdXcH2TJJOmdImUbhJKtbhWXTdnfIzxGHd22d
	 GIyHeTleSllMUhV1Dx6T9+1L2kxnaETVPgHc2CacdRghSbtZ8squsMNCHarXn6p0+OO1r
	 c62zJMS7elM3LqieMTQnfXtf4DaBsliGkqwJGRTFl2lH7Ame3mGkdnJCrtBmegZ8VWJB9
	 fATP7AtIJuWlQ3atZqL88Z5gEpnykJlVaiezIpUNZvOWcuK5iD+YYHGctL0xAx23OQkYV
	 kqkYU/woIS4TNL55E1+dviOGlI6xETYgpNTrYJoY3oi/FSv8PnvqTUjy8sU0Fj23KyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954208;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IaMjkBi8sdX8Yt3TJ87h/KNDEdyupEGqyn83/piQ0V0=;
	b=va+6LAlXfJ1Ay3364eqFOu10waSj2eeaj/2m0tmUOWNPPVeXJeqGR3VOZM3IYg3Lh9kf
	 wS72ANlc+3KqD2010sSwNtyPBUAOmtuJpdQ9/tvgD7JEtDUKupsBAzUJ3slM4uHb47wGc
	 N2Eb5MC7TzJmBW0ro/jPcfz2CHy8R/lpvjbHiTHBMSW2jAHucsNe1/81sGBxbRzo3r66G
	 ZOUHaHflp1G5H4q0CAuMBqkaNVSRUpvaySrKAH/0DkOd/Gs81KIBWup9g+jDArTpujAx4
	 7qpl3UDTsZSnrRBZnEYlHdm2fTxUrX2+UHVkObu/1Q2usVzDeu/12tXinK3Eb7ZriQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QzUKWZax;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F359E606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 01:56:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QzUKWZax
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3EBA1F0092B;
	Fri, 11 Dec 2026 01:56:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796954207;
	bh=IaMjkBi8sdX8Yt3TJ87h/KNDEdyupEGqyn83/piQ0V0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QzUKWZax2FJu/aQxnLKWC55ptMxSmBUmLnjTdWTDym/hVnpJqWQ8CrkPPGeO0TzPp
	 L1gMw3cXgmrFUfHR8m1MtL74XDwAwHfqnqXxiFEhZjdcfBrnGiFFfHQaZ3X+/JoNXQ
	 XA4qwHvDbEZHGSw2kOytRhq1J4A4861fXi+0KG6WSBm6mjNZ2QTlB8zetz75Mxk7iM
	 VmEuPpYuWu64t8CSgUFTiTslyLul5y2hd/I+HkIt3P0wpKl3jBrPfhlZHRjEY2C8zF
	 NBjpDXIopU3NNY89+B9n8EuagH1BEUM0UlaL9QuiX/EQjODiZWxymPaRSvWBDD1cgE
	 zmkU33ruGmatw==
Message-ID: <sashiko-outbox-262328@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] HID: logitech-hidpp: avoid blocking suspend on
 HID++ probe queries
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yupeng Jian" <jianyupeng@honor.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211013503.6008-2-jianyupeng@honor.com>
References: <20261211013503.6008-1-jianyupeng@honor.com>
 <20261211013503.6008-2-jianyupeng@honor.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 01:56:47 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] HID: logitech-hidpp: deferred hidpp_connect_event() runs with
  transport closed
- [High] HID: logitech-hidpp: raw-request suspend errors skip setting
  init_interrupted
- [High] HID: logitech-hidpp: pm_chain_head rwsem deadlock on HIDP
  suspend
- [Medium] HID: logitech-hidpp: mid-init suspend stalls probe and
  registers partial input
- [Medium] HID: logitech-hidpp: hibernation unhandled by wait loop and
  hidpp_pm_notifier()
- [Medium] HID: logitech-hidpp: unsynchronized init_interrupted race can
  lose resume init
- [Low] HID: logitech-hidpp: hidpp_wait_for_answer() polls at 10 Hz
  instead of wake_up
- [Low] HID: logitech-hidpp: __do_hidpp_send_message_sync() comment
  misplaced on helper
- [Low] hid: unsynchronized access to init_interrupted in
  hidpp_wait_for_answer()
--

commit f382d51f3f3674620e66c49d9c475c14d6675feb
Author: Yupeng Jian <jianyupeng@honor.com>

HID: logitech-hidpp: avoid blocking suspend on HID++ probe queries

This commit breaks the 5-second HID++ response wait into 100 ms slices that
abort early when pm_suspend_in_progress() is true, and registers a PM
notifier to reschedule hidpp->work on PM_POST_SUSPEND if initialization was
interrupted.

> diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-=
hidpp.c
> index 60fc6b86a0857..38ff12c67c355 100644
> --- a/drivers/hid/hid-logitech-hidpp.c
> +++ b/drivers/hid/hid-logitech-hidpp.c

[ ... ]

> @@ -190,6 +192,7 @@ struct hidpp_device {
>  	wait_queue_head_t wait;
>  	int very_long_report_length;
>  	bool answer_available;
> +	bool init_interrupted;
>  	u8 protocol_major;
>  	u8 protocol_minor;

[Severity: Low]
Can concurrent plain accesses to hidpp->init_interrupted cause a data race?
hidpp_wait_for_answer() writes it under hidpp->send_mutex on non-freezable
workqueues (such as hidpp->work, hidpp->reset_hi_res_work, and the FF
workqueue), while hidpp_connect_event() writes it and hidpp_pm_notifier()
reads it without holding send_mutex.  Using atomic/bitops or a shared lock
would avoid KCSAN data races across these contexts.

[ ... ]

> @@ -292,6 +296,31 @@ static int __hidpp_send_report(struct hid_device *hd=
ev,
>   * - negative error means transport error
>   * - positive value means protocol error
>   */
> +static int hidpp_wait_for_answer(struct hidpp_device *hidpp)

[Severity: Low]
The block comment directly above belongs to __do_hidpp_send_message_sync()
(and is referenced by sibling helpers), but now sits above
hidpp_wait_for_answer(), which neither sends messages nor returns positive
protocol errors.

> +{
> +	unsigned long deadline =3D jiffies + 5 * HZ;
> +
> +	while (time_before(jiffies, deadline)) {
> +		unsigned long now =3D jiffies;
> +		unsigned long left;
> +
> +		if (time_after_eq(now, deadline))
> +			break;
> +		left =3D deadline - now;
> +
> +		if (wait_event_timeout(hidpp->wait, hidpp->answer_available,
> +				       min_t(unsigned long, left, HZ / 10)))
> +			return 0;
> +
> +		if (pm_suspend_in_progress()) {
> +			hidpp->init_interrupted =3D true;
> +			break;
> +		}
> +	}
> +
> +	return -ETIMEDOUT;
> +}

[Severity: Low]
Does polling at HZ / 10 unnecessarily wake the CPU 50 times per 5-second
timeout (150 times across the three retries in hidpp_send_message_sync())
whenever a paired wireless device is asleep or out of range during normal
operation?  Since a per-device PM notifier is already registered, setting a
flag and calling wake_up(&hidpp->wait) on suspend/hibernation prepare would
keep a single 5 * HZ wait with zero polling wakeups.

[Severity: Medium]
Does checking pm_suspend_in_progress() only after wait_event_timeout()
expires still stall suspend when suspend starts mid-initialization?  Each
subsequent query and retry transmits a report and sleeps 100 ms before
noticing suspend is active.

In addition, once hidpp_root_get_protocol_version() succeeds,
hidpp_connect_event() ignores errors across the remaining queries
(reprog controls, wireless index, device name, up to four battery queries in
hidpp_initialize_battery(), and hires scroll) without checking
hidpp->init_interrupted, adding seconds of suspend delay and, for
HIDPP_QUIRK_DELAYED_INIT devices, falling through to register
hidpp->delayed_input with incomplete metadata so the post-resume rerun skips
re-creating it.

> @@ -316,8 +345,7 @@ static int __do_hidpp_send_message_sync(struct hidpp_=
device *hidpp,
>  		goto out;
>  	}
> =20
> -	if (!wait_event_timeout(hidpp->wait, hidpp->answer_available,
> -				5*HZ)) {
> +	if (hidpp_wait_for_answer(hidpp)) {

[Severity: High]
Does __do_hidpp_send_message_sync() skip setting hidpp->init_interrupted
when __hidpp_send_report() fails during suspend?

BLE HOGP devices do not set HIDPP_QUIRK_FORCE_OUTPUT_REPORTS and therefore
use hid_hw_raw_request().  With commit "HID: uhid: make report-queue wait
suspend-aware", __uhid_report_queue_and_wait() returns -EIO on suspend, so
__hidpp_send_report() returns an error and jumps to out: before reaching
hidpp_wait_for_answer().  Because hidpp_wait_for_answer() is the only place
that sets init_interrupted, hidpp_pm_notifier() never reschedules
hidpp->work after resume and those devices remain permanently uninitialized.

[ ... ]

> @@ -4458,6 +4486,21 @@ static struct input_dev *hidpp_allocate_input(stru=
ct hid_device *hdev)
>  	return input_dev;
>  }
> =20
> +static int hidpp_pm_notifier(struct notifier_block *nb, unsigned long ac=
tion,
> +			     void *data)
> +{
> +	struct hidpp_device *hidpp =3D
> +		container_of(nb, struct hidpp_device, pm_notifier);
> +
> +	if (action !=3D PM_POST_SUSPEND)
> +		return NOTIFY_DONE;

[Severity: Medium]
Does this leave system hibernation unhandled?  pm_suspend_target_state is
only updated in suspend_devices_and_enter(), so pm_suspend_in_progress()
stays false during hibernation while dpm_prepare(PMSG_FREEZE) blocks in
wait_for_device_probe() after userspace is frozen, and hidpp_pm_notifier()
ignores PM_HIBERNATION_PREPARE, PM_POST_HIBERNATION, and PM_POST_RESTORE.

> +
> +	if (hidpp->init_interrupted)
> +		schedule_work(&hidpp->work);
> +
> +	return NOTIFY_DONE;
> +}

[Severity: Medium]
Can a race between hidpp_wait_for_answer() and hidpp_pm_notifier() lose the
post-resume reschedule?

CPU0                            CPU1
----                            ----
hidpp_wait_for_answer()
  pm_suspend_in_progress()
    -> true
                                suspend_devices_and_enter()
                                  pm_suspend_target_state =3D PM_SUSPEND_ON
                                  suspend_finish()
                                    hidpp_pm_notifier(PM_POST_SUSPEND)
                                      if (hidpp->init_interrupted)
                                        -> false  <-- retry lost
  hidpp->init_interrupted =3D true
  return -ETIMEDOUT

When an asynchronous hidpp->work runs concurrently with an aborted or fast
suspend/resume, hidpp_connect_event() aborts on -ETIMEDOUT after
PM_POST_SUSPEND has already observed init_interrupted as false, leaving the
device uninitialized until the next connect event.

[ ... ]

> @@ -4772,6 +4818,8 @@ static int hidpp_probe(struct hid_device *hdev, con=
st struct hid_device_id *id)
> =20
>  	/* Check for connected devices now that incoming packets will not be di=
sabled again */
>  	hid_device_io_start(hdev);
> +	hidpp->pm_notifier.notifier_call =3D hidpp_pm_notifier;
> +	register_pm_notifier(&hidpp->pm_notifier);
>  	schedule_work(&hidpp->work);
>  	flush_work(&hidpp->work);

[Severity: High]
Does the deferred hidpp_connect_event() scheduled on PM_POST_SUSPEND run
with the HID transport already closed?

Right after flush_work(&hidpp->work), hidpp_probe() calls
hid_hw_close(hdev).  When no userspace consumer has opened the device (which
is always true while userspace is frozen during suspend, and guaranteed for
HIDPP_QUIRK_DELAYED_INIT devices because HID_CONNECT_HIDINPUT is masked out
until hidpp_connect_event() succeeds), ll_open_count drops to zero:
usbhid_close() kills usbhid->urbin on USB devices without
HID_QUIRK_ALWAYS_POLL (including G920/G923) and uhid_hid_close() sends
UHID_CLOSE.  When hidpp_pm_notifier() later reschedules hidpp->work,
hidpp_connect_event() clears init_interrupted without calling
hid_hw_open(hdev), so no replies arrive and deferred initialization fails
permanently.

> @@ -4803,6 +4851,8 @@ static void hidpp_remove(struct hid_device *hdev)
> =20
>  	sysfs_remove_group(&hdev->dev.kobj, &ps_attribute_group);
> =20
> +	unregister_pm_notifier(&hidpp->pm_notifier);
> +
>  	hid_hw_stop(hdev);
>  	cancel_work_sync(&hidpp->work);
>  	cancel_work_sync(&hidpp->reset_hi_res_work);

[Severity: High]
Does calling unregister_pm_notifier() in hidpp_remove() self-deadlock on
pm_chain_head.rwsem when suspending with a Classic Bluetooth (HIDP) Logitech
device connected?

suspend_prepare()
  blocking_notifier_call_chain_robust(&pm_chain_head, ...)
    down_read(&pm_chain_head.rwsem)
    hci_suspend_notifier()
      hci_suspend_dev() -> ... -> hci_abort_conn_sync()
        hci_conn_failed() -> ... -> hidp_session_remove()
          hidp_session_dev_del()
            hid_destroy_device() -> ... -> hidpp_remove()
              unregister_pm_notifier(&hidpp->pm_notifier)
                down_write(&pm_chain_head.rwsem)  <-- self-deadlock

A similar deadlock occurs if hidp_session_remove() runs
cancel_work_sync(&session->dev_init) while hidpp_probe() is blocked in
register_pm_notifier(), or via an ABBA lock inversion between
hci_dev_lock(hdev) and pm_chain_head.rwsem if hci_disconn_complete_evt()
tears down the HIDP session first.  Using HID driver .suspend/.resume
callbacks or a single module-level PM notifier instead of per-device
register/unregister in probe/remove would avoid acquiring
pm_chain_head.rwsem during device teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211013503.6008=
-1-jianyupeng@honor.com?part=3D1
