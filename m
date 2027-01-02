Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798901110;
	b=NmLlDmN1UzjPUfda4J/YTDnn1Svzk5n9pEiSWHbR1RD+G6epLA7GvIHI6mAPf/GzMU/0
	 Asfv1R2DssFn3AAAEolkajbIfhc93jdXkPzwFJLVlt5N45IGVgiFrxhqZ3EBunDQNFcr7
	 La90hECUkWF8nVZOXPf/wrucE2divLbr10Q3QXVlmy0SsLo3XRyBGbomTb2Lf4HXhhmq4
	 WERmSYHgR93EiXZEWiOQ+z9+HQ57v4MH54MFzS4kK4jHG9U1gV7E/CzlhbaZP+aPhWGb8
	 vq0wcre++1BQede6OLWN5y30dQi+UD19PXjSeyfK/3ScpP4NbwWZ1WHsAgN5bw4esdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798901110;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s5wnBxF8LwpnPdfUfBeV18DJfGTCUkPJLJz4kX6nErQ=;
	b=PeTjWwaOrJRzZx+URvEFpdCH4bGIQCmI7CBrNT6lvhf3na3sgF/wApcNLWhcdvCJ4wzW
	 Q2Yk8e+eWPJ5kD4RVKLXwGR3B04p5nZulaj2Rf/PibGfFupFpa8+gpoNR6xYCx3BYtMwx
	 1IiC4cgobZiTZhIeFW6dUwRiIXpAuGyHsxtsrzLdshmZ0QqnWkXqDYr9UEaXIUx90d+hY
	 7LcWt77ctFewab5eDuP3STtwGI5LdWo9eG1Fy24p5RMP7foIgBOSaagzr+pcvD4x+FQiu
	 m6hcZVVLpY0jALH/jbJZXJuQL7ZbYfJ98yjhaf94XucReahYrm7ifcGiuuh3Sev1rEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GWJEpSh2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C274606A31F
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 14:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GWJEpSh2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC8FB1F000CA;
	Sat,  2 Jan 2027 14:45:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798901109;
	bh=s5wnBxF8LwpnPdfUfBeV18DJfGTCUkPJLJz4kX6nErQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GWJEpSh22ufvh0hjH8jQ2chVmjH+cHKB0VgSRY4MOGCvE9FpdjU0+2jn5OC3RvOux
	 v8eqVOiE9fSzOlTOFVXsMIkfCDs9ZIjh9SdyG7K3EyBrm0jKQJ6KKVn8oPE9G/Rfoe
	 kVz7skyZhPkady+H2+AV0SqXT/jq2/DkRTrU2/ADACrDVFBaYpx+4nWVJU38kE+Gn3
	 P3tv9BRs+86swnwVvrrdwz8qTsTDec2wCimmcJ8T0QmR9iGEg6eaysGUwiDadPbG0m
	 rtaxYhxB52EKeM05pU1aqb1qZSeUK048F9dHjPQgpn7WbVgoBEjR2Yyv4NpaeVjzDH
	 yBWRoF0k1VRIA==
Message-ID: <sashiko-outbox-295545@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] HID: add Lenovo Legion M600s battery driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brahmajit Das" <listout@listout.xyz>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20270102143513.169686-1-listout@listout.xyz>
References: <20270102143513.169686-1-listout@listout.xyz>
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
Date: Sat, 02 Jan 2027 14:45:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: legion_mouse_remove() blocks raw_event() and stalls 500 ms
  on query
--

commit e71a6fb46054369383f9d658901e86056345c06c
Author: Brahmajit Das <listout@listout.xyz>

HID: add Lenovo Legion M600s battery driver

This commit adds a HID driver for the Lenovo Legion M600s wireless gaming
mouse 2.4 GHz receiver that exposes battery capacity, voltage, and charging
status through the power supply subsystem.

Link: https://github.com/krisgfx9/Wireless-Device-Battery-Monitor/issues/45=
48

> diff --git a/drivers/hid/hid-lenovo-legion-mouse.c b/drivers/hid/hid-leno=
vo-legion-mouse.c
> new file mode 100644
> index 0000000000000..c1508fc1c493d
> --- /dev/null
> +++ b/drivers/hid/hid-lenovo-legion-mouse.c

[ ... ]

> +static void legion_mouse_remove(struct hid_device *hdev)
> +{
> +	struct legion_mouse *lm =3D hid_get_drvdata(hdev);
> +
> +	if (lm) {
> +		/* no more property reads, hence no more device commands */
> +		power_supply_unregister(lm->battery);
> +		hid_hw_close(hdev);
> +	}
> +
> +	hid_hw_stop(hdev);
> +}

[Severity: Low]
Can legion_mouse_remove() stall for the full 500 ms command timeout when
device removal overlaps with an in-flight battery query?

hid_device_remove() holds hdev->driver_input_lock across
legion_mouse_remove(), while power_supply_get_property() holds a read lock
on psy->epc_sem across legion_mouse_cmd():

CPU0                              CPU1
power_supply_get_property()
  down_read(&psy->epc_sem)
  legion_mouse_cmd()
    wait_for_completion_timeout()
                                  hid_device_remove()
                                    down(&hdev->driver_input_lock)
                                    legion_mouse_remove()
                                      power_supply_unregister()
                                        down_write(&psy->epc_sem)
                                          <-- blocks on CPU0
<irq>
  __hid_input_report()
    down_trylock(&hdev->driver_input_lock)
      <-- -EBUSY, response dropped

Because __hid_input_report() drops incoming reports while driver_input_lock
is held, legion_mouse_raw_event() cannot run to complete lm->resp_done even
if the mouse answers promptly.  Any removal that races with a battery read
therefore waits out the full LEGION_CMD_TIMEOUT_MS delay.

Setting a removing flag under lm->rx_lock and calling
complete_all(&lm->resp_done) before power_supply_unregister(), then
checking that flag in legion_mouse_cmd(), would abort in-flight queries
immediately on teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102143513.1696=
86-1-listout@listout.xyz?part=3D1
