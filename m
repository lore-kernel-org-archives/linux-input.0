Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953740;
	b=P/8fXqmqZ4NaAi+rArh8IZMRyFd08InEAb/OmMvRl6pRwc56h4F22wYUnLR44JwGRTFi
	 tRcAAOhUqxstWGfMERaFOGbgwV76THi7bojIMj2CxQKTDqUxEWVq+pxKdVbaeXWk9gAaI
	 mOqTJNRjPlzdJ9RpWg+ezJCWfjbO62UHsfNJpQsdLj4Z1L2ZFbr3CGC9N5C1n1K4dOngl
	 NxPGBEw1Z8LzH2bpigpsKLFiWzZ6zVEEGcOBnTqkUJPEuBM8Qyy1aoLj9hV437KMfugi3
	 JlclX/44bOAH7kwZDMt7+HGSTT4ny07Chknq1vdGZq7W3QBuKjkeoIEyhXlXUYC5nhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953740;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W/cz2lLhD/6bK6cCpELc+xdUW1MctxCHYu6ONKFb8qE=;
	b=t9VeV5sPkBuTeMG9gpkj5dF5730613XMKpmtkkSLmulUvYR1gpL5Ro9Uc3DX2XhlQ2ZD
	 EmSpfS/128928Yq/wOakFDEo/gE7E41E363aHP3wH+I/ATbyIZC7aLaU6iAUFQHqK+miM
	 L3up0NulbscvodusuGMe5zdoHRyc5Vsj7VAFG1n+AaIy7kOV31B3PJ+b51Ccb9ss6dv0f
	 SuGkvqxW9cUdK+kVQ24nh+QOvqvzjWlsiGATnvmh9kMIhdJIZFu0cUqIvBWodOvI+mGyK
	 eX2wDsL7iPLkbgE9z6KaY4LGfmf7zMAHb9HwsjhhVGGJWc28uhdX6lr8huqyuLorFMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=igpyWZY8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB3AB606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 01:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=igpyWZY8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AA631F00A04;
	Fri, 11 Dec 2026 01:49:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796953740;
	bh=W/cz2lLhD/6bK6cCpELc+xdUW1MctxCHYu6ONKFb8qE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=igpyWZY8tBJdgjkMBlSMHqE79h6S20AnPXC0QxBgQZzfANxGwo6OwWRrwuhGs4jYY
	 hegLl0HjYuv42oy2hFNHqCOZ10ZDLcdVvv3f0Qsx6/ZdGPfipMQWCLK5/AblHQVQmT
	 lmQr0HoWjHVfJamglk/4stT8Ap5SXbNroZlVQxVjayuVxbZMCSOdOQn1SY8s4yeda4
	 IsJ4/GEdegyT0TfXlt/v6oo9ts9y6AyKPk0ThUaRVpJP8rc3/XJybT9fm9Z3omGJ57
	 O0VgS95btcKWEUqHg/Vb5z8Uhaug18h54+RiETXibcWHnNydEd5wcT9rZqR3K3zvED
	 8dFebqiIjcb+w==
Message-ID: <sashiko-outbox-262318@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] HID: uhid: make report-queue wait suspend-aware
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yupeng Jian" <jianyupeng@honor.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211013503.6008-3-jianyupeng@honor.com>
References: <20261211013503.6008-1-jianyupeng@honor.com>
 <20261211013503.6008-3-jianyupeng@honor.com>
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
Date: Fri, 11 Dec 2026 01:48:59 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] HID: uhid: __uhid_report_queue_and_wait() misses hibernation
- [Medium] HID: uhid: __uhid_report_queue_and_wait() queues stale events
  in suspend
- [Medium] HID: uhid: suspend -EIO bypasses hidpp init_interrupted and
  triggers retries
- [Low] HID: uhid: 10 Hz polling in __uhid_report_queue_and_wait() adds
  timer wakeups
- [Low] HID: uhid: deadline - jiffies underflow in
  __uhid_report_queue_and_wait()
--

commit 081ee566117e6bdb609dbd7777f2dafa8c019e41
Author: Yupeng Jian <jianyupeng@honor.com>

HID: uhid: make report-queue wait suspend-aware

This commit replaces the single 5-second wait in
__uhid_report_queue_and_wait() with a loop that waits in 100 ms slices
and aborts early when pm_suspend_in_progress() is true.

> diff --git a/drivers/hid/uhid.c b/drivers/hid/uhid.c
> index 37b60c3aaf66a..1f5ff220994d8 100644
> --- a/drivers/hid/uhid.c
> +++ b/drivers/hid/uhid.c

[ ... ]

> @@ -193,9 +195,19 @@ static int __uhid_report_queue_and_wait(struct uhid_=
device *uhid,
>  	uhid_queue(uhid, ev);
>  	spin_unlock_irqrestore(&uhid->qlock, flags);

[Severity: Medium]
Should this check for suspend before queueing ev and entering the wait loop?

By the time pm_suspend_in_progress() becomes true, suspend_freeze_processes=
()
has already frozen userspace, so the peer cannot read uhid->outq or reply.

Multi-report callers such as mt_set_modes() still enqueue an event into the
32-entry uhid->outq ring and sleep 100 ms per report, adding suspend latency
and leaving aborted commands to run after resume.

Checking for suspend before uhid_queue() and calling kfree(ev) would fail
immediately without polluting uhid->outq.

> -	ret =3D wait_event_interruptible_timeout(uhid->report_wait,
> +	deadline =3D jiffies + 5 * HZ;
> +	do {
> +		unsigned long left =3D deadline - jiffies;
> +
> +		ret =3D wait_event_interruptible_timeout(uhid->report_wait,
>  				!uhid->report_running || !READ_ONCE(uhid->running),
> -				5 * HZ);
> +				min_t(unsigned long, left, HZ / 10));

[Severity: Low]
Can deadline - jiffies underflow here?

jiffies is read once in the trailing time_before() check and again when
computing left.  If jiffies advances past deadline between those reads, left
wraps to a large unsigned long and min_t(unsigned long, left, HZ / 10) slee=
ps
for an extra 100 ms past the 5-second timeout.

Sampling now =3D jiffies once per iteration and breaking on
time_after_eq(now, deadline), as hidpp_wait_for_answer() does in commit
"HID: logitech-hidpp: avoid blocking suspend on HID++ probe queries", avoids
the underflow.

[Severity: Low]
Does polling at HZ / 10 add unnecessary timer wakeups outside suspend?

During normal operation, a slow or timing-out report now triggers up to 50
wakeups at 100 ms intervals instead of one 5-second wait, even when
CONFIG_SUSPEND is disabled.  A PM notifier waking uhid->report_wait on sleep
entry would avoid periodic wakeups outside suspend.

> +		if (ret)
> +			break;
> +		if (pm_suspend_in_progress())
> +			break;
> +	} while (time_before(jiffies, deadline));

[Severity: Medium]
Does pm_suspend_in_progress() miss hibernation?

pm_suspend_in_progress() only checks pm_suspend_target_state, which stays
PM_SUSPEND_ON during hibernation.  In hibernate(), freeze_processes() freez=
es
userspace before hibernation_snapshot() -> dpm_prepare(PMSG_FREEZE) ->
wait_for_device_probe(), so hibernation still stalls for 5s per report.

Registering a PM notifier for suspend and hibernation prepare/post events to
set a flag and wake uhid->report_wait would cover both sleep paths without
polling.

>  	if (!ret || !READ_ONCE(uhid->running) || uhid->report_running)
>  		ret =3D -EIO;

[Severity: Medium]
Does returning -EIO on suspend break the post-resume re-initialization added
for Logitech HID++ devices in commit "HID: logitech-hidpp: avoid blocking
suspend on HID++ probe queries"?

For HID++ devices without HIDPP_QUIRK_FORCE_OUTPUT_REPORTS (including BLE
devices), __hidpp_send_report() calls hid_hw_raw_request() and maps -EIO to
-1.  __do_hidpp_send_message_sync() then zeroes response and jumps to out,
skipping hidpp_wait_for_answer() where hidpp->init_interrupted is set.

Because response->report_id is zero, hidpp_send_message_sync() retries three
times during suspend, and after resume hidpp_pm_notifier() sees
hidpp->init_interrupted as false and never reschedules hidpp->work, leaving
the device uninitialized.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211013503.6008=
-1-jianyupeng@honor.com?part=3D2
