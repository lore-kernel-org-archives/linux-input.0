Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613038;
	b=tDkS43rgslMm+gkEnuMy+Iwadajnc8qlTOnuSprrwcddhE1TgCH9e9jh5EguB+wcnDam
	 YlsoTUuTJ+WJzeYxiA8cTmKKVp/ZFQFB7VHlgaxWoA0ZKX17de1rBwcy0EcacOLfrFVct
	 mtaXPwuWL3lecE4R16GARbsW7O0LxpNUrq53wp14CG8WflCqFFJSHaQ/zgQoRPx5+0nT0
	 Ue9QYIWCqbZg4HJIbmKqXfteYK8CE6zBTX2fXIioasSQaDPGuctTnhz2+lfGg/0l+6yV1
	 uVE1ZsVNKEDzQmg4Z+UKDVpPSa5qKIx1BlAO5DIYWfMlLYTc88xA0heWJHgmcZ07VbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613038;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vFuwKo5HO7+UwrZEbvQUssY5YRCdazAxRezKsSW6S8Q=;
	b=4abkGlCN1iazKqOy/5Uw+FFe/3MyEBIoMWivbx/NrCBWgW648gsLvuvLf/9Y4PgkgsA5
	 nGWt9p7gnbK96MSwEiTKi0q8Eam831uID7bedk9zL5RXWCiQ5j7vbT5178ujQEJrYtTTJ
	 vXLO9pghLTKDQcSHi1RYdiejGrXbGiRSWXow4b10yxBeR2xSrmQZZSyb2A9teUahW3MPr
	 o+ovmV4cgY0eT4JHMhAOV0FSl9adfiHYe6glAociiCQJvTYiVUd4tOYTo4seghJeHknkI
	 eedoj55aAJtyiJqhSuwCii29cVaMp2p75KJzllKiBmtrxgKdgDCL2Fy43pXXLCH8U4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzq40mfP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B2A606A339
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 16:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzq40mfP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2335F1F000E7;
	Fri, 18 Dec 2026 16:57:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613038;
	bh=vFuwKo5HO7+UwrZEbvQUssY5YRCdazAxRezKsSW6S8Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dzq40mfPOY4P1S0Dsyrby0SPQh2uRQxT15IDr/DLt0NstjPf8ATJgsJ/WYEqlagJA
	 zyMsNFNO2caSzqQ+2oBELndzvR3kYfJ3R1Vf2S6unxQyh/xpMC9NZFnBqOn4EASo/Y
	 CTPImabdRNe5IslCWQDdG1Psbpgm9JaqYc/77BqfdG+cLdQxJwQuYWaXeizjFhGWbI
	 YwENaFHNofoAORX3ADNesn7FTxiGPxxwleMthiUMHD5cG1tVdHk7JVPrCNEYoB5d8T
	 W7cUacRDlcUxoVZ7FOMwCVAXHTF3cwg1ZmNLbE98XKe8/rxGgJAcM6V0sPd+SYMDDH
	 46yxoUfaImRqQ==
Message-ID: <sashiko-outbox-278232@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: i2c-hid: wake the FTSC1000 touchscreen on first
 open
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shi Lecun" <szdytom@qq.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <tencent_C659B931FA85DADE3E2B2D33F310B0489406@qq.com>
References: <tencent_C659B931FA85DADE3E2B2D33F310B0489406@qq.com>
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
Date: Fri, 18 Dec 2026 16:57:17 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] HID: i2c-hid: first-open quirk in i2c_hid_open() can fire
  during probe
- [Medium] HID: i2c-hid: discarded PWR_SLEEP error in i2c_hid_open()
  blocks retry
- [Medium] HID: i2c-hid: i2c_hid_open() sets I2C_HID_STARTED before
  power cycle
- [Medium] HID: i2c-hid: i2c_hid_open() power cycle races with suspend
  and remove
- [Medium] HID: i2c-hid: FTSC1000 sleep-on-open quirk not re-run after
  PM restore/D3cold
- [Low] HID: i2c-hid: i2c_hid_get_report() bypasses reset_lock during
  i2c_hid_open()
--

commit 1200a75f29749239346fa7af14b457a05c1ff42a
Author: Shi Lecun <szdytom@qq.com>

HID: i2c-hid: wake the FTSC1000 touchscreen on first open

This commit adds a quirk for the FTSC1000 touchscreen (2808:5662) to
send I2C_HID_PWR_SLEEP, wait 100 ms, and send I2C_HID_PWR_ON the first
time the HID device is opened.

Link: https://discussion.fedoraproject.org/t/fedora-42-on-huawei-matebook-g=
t-14-touchscreen-didnt-work/154765/2

> diff --git a/drivers/hid/i2c-hid/i2c-hid-core.c b/drivers/hid/i2c-hid/i2c=
-hid-core.c
> index 896ce29e7647e..275dc4f2c3e4e 100644
> --- a/drivers/hid/i2c-hid/i2c-hid-core.c
> +++ b/drivers/hid/i2c-hid/i2c-hid-core.c

[ ... ]

> @@ -850,6 +854,29 @@ static int i2c_hid_open(struct hid_device *hid)
>  	struct i2c_hid *ihid =3D i2c_get_clientdata(client);
> =20
>  	set_bit(I2C_HID_STARTED, &ihid->flags);

[Severity: Medium]
Should I2C_HID_STARTED be set after the power cycle succeeds rather than
before?

client->irq is already enabled, and i2c_hid_get_input() checks
I2C_HID_STARTED without holding ihid->reset_lock or hdev->ll_open_lock:

CPU0                              IRQ thread
i2c_hid_open()
  set_bit(I2C_HID_STARTED, ...)
  i2c_hid_set_power(PWR_SLEEP)
  msleep(100)
                                  i2c_hid_irq() -> i2c_hid_get_input()
                                    test_bit(I2C_HID_STARTED, ...)
                                    pm_wakeup_event(...)
                                    hid_safe_input_report()  <-- early
  i2c_hid_set_power(PWR_ON) -> err
  clear_bit(I2C_HID_STARTED, ...)

That allows input reports and wakeup events to be delivered before open
completes or even when I2C_HID_PWR_ON fails.  Setting I2C_HID_STARTED
after the quirk block avoids this and removes the need to clear it on
error.

> +
> +	/*
> +	 * FTSC1000 acknowledges RESET but may not report touches after
> +	 * boot. Sending SLEEP and ON immediately after hid_add_device()
> +	 * does not help. Do it once when input reporting starts instead.
> +	 */
> +	if ((ihid->quirks & I2C_HID_QUIRK_SLEEP_ON_FIRST_OPEN) &&
> +	    !test_and_set_bit(I2C_HID_FIRST_OPEN_DONE, &ihid->flags)) {

[Severity: Medium]
Can this one-shot workaround fire synchronously during probe before
feature requests or any settle delay have completed?

In hid_add_device() -> mt_probe(), hid_hw_start(hdev, HID_CONNECT_DEFAULT)
registers input devices before mt_set_modes() runs.  When /dev/input/mice
is open under CONFIG_INPUT_MOUSEDEV, mousedev_ids[] matches touchscreens
(BTN_TOUCH, ABS_X | ABS_Y), so input_register_device() synchronously calls
mousedev_connect() -> mixdev_add_device() -> input_open_device() ->
hid_hw_open() -> i2c_hid_open().

The sleep/wake sequence then runs even earlier than the known-failing
placement after hid_add_device(), permanently sets
I2C_HID_FIRST_OPEN_DONE, and leaves touch input non-functional until
module reload or reboot.

[Severity: Medium]
Does I2C_HID_FIRST_OPEN_DONE prevent the workaround from running again
after a cold power-on during S4 hibernate restore or S3 D3cold resume?

i2c_hid_core_pm_restore() and i2c_hid_core_resume() only send
I2C_HID_PWR_ON without a preceding I2C_HID_PWR_SLEEP and 100 ms delay,
and I2C_HID_FIRST_OPEN_DONE is never cleared once set.  Because display
servers typically keep the input device open across suspend/hibernate,
touch input may stay silent after resume or restore until the driver is
reloaded.

> +		int ret;
> +
> +		guard(mutex)(&ihid->reset_lock);

[Severity: Medium]
Can this power cycle race with i2c_hid_core_suspend(),
i2c_hid_core_remove(), or panel-follower suspend/resume?

i2c_hid_open() holds only ihid->reset_lock across the 100 ms sleep,
while i2c_hid_core_suspend() and i2c_hid_core_resume() (without
I2C_HID_QUIRK_RESET_ON_RESUME) do not acquire ihid->reset_lock.  Because
i2c_hid_core_remove() suspends and powers down the hardware before
hid_destroy_device() tears down input and hidraw nodes:

CPU0                              CPU1
i2c_hid_open()
  lock(&ihid->reset_lock)
  i2c_hid_set_power(PWR_SLEEP)
  msleep(100)
                                  i2c_hid_core_remove()
                                    i2c_hid_core_suspend(ihid, true)
                                      i2c_hid_set_power(PWR_SLEEP)
                                      disable_irq(...)
                                      i2c_hid_core_power_down(ihid)
  i2c_hid_set_power(PWR_ON)  <-- sent after suspend/power_down

This can send I2C_HID_PWR_ON after suspend or removal has put the device
to sleep or powered it off, leaving the controller awake after removal
or issuing I2C transfers while power is disabled.

[Severity: Low]
Can i2c_hid_get_report() transmit a GET_REPORT while i2c_hid_open() holds
the controller in I2C_HID_PWR_SLEEP?

Unlike i2c_hid_output_raw_report(), i2c_hid_get_raw_report() ->
i2c_hid_get_report() only takes ihid->cmd_lock, which is released during
msleep(100) and the 60 ms delay in i2c_hid_set_power():

CPU0                              CPU1
i2c_hid_open()
  lock(&ihid->reset_lock)
  i2c_hid_set_power(PWR_SLEEP)
  msleep(100)
                                  hid_bpf_hw_request()
                                    i2c_hid_get_raw_report()
                                      i2c_hid_get_report()
                                        lock(&ihid->cmd_lock)
                                        GET_REPORT  <-- during sleep
  i2c_hid_set_power(PWR_ON)

An open-independent caller such as HID-BPF can issue GET_REPORT while the
device is asleep, causing spurious I2C errors or disturbing the wakeup
sequence.  Acquiring ihid->reset_lock in i2c_hid_get_raw_report() to
match i2c_hid_output_raw_report() would serialize them.

> +
> +		if (!i2c_hid_set_power(ihid, I2C_HID_PWR_SLEEP))
> +			msleep(100);
> +
> +		ret =3D i2c_hid_set_power(ihid, I2C_HID_PWR_ON);
> +		if (ret) {
> +			clear_bit(I2C_HID_FIRST_OPEN_DONE, &ihid->flags);
> +			clear_bit(I2C_HID_STARTED, &ihid->flags);
> +			return ret;
> +		}
> +	}

[Severity: Medium]
If i2c_hid_set_power(ihid, I2C_HID_PWR_SLEEP) fails with a transient I2C
error, doesn't discarding its return value prevent the next open from
retrying?

When I2C_HID_PWR_SLEEP fails, msleep(100) is skipped and I2C_HID_PWR_ON
is likely to succeed since the controller never entered sleep.
I2C_HID_FIRST_OPEN_DONE then stays permanently set and i2c_hid_open()
returns 0 without ever completing the sleep/wake cycle, leaving touch
input broken until driver reload or reboot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_C659B931FA8=
5DADE3E2B2D33F310B0489406@qq.com?part=3D1
