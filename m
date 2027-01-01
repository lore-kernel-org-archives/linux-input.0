Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797948;
	b=jh8IWT9uv3SNe2CYmPVsUFSl/ftK44t+GXLV5+/r24AiL4eq3rbnaK5AkOCTYyEjVe4n
	 CJbkzY/jvS3kG6nmhOrqGEJAJKUDf5QyBJ6JkQEJJtipxGHs41N7ZFGdENW0/BTUs8YZC
	 MN2OBlfVXuCPPY+mYy7Nl4DL1kZZSyiIpExbWFi9LfNHZgkT20qYizoXqCiS6gCj2T+Lk
	 K06ti6B3pGtybtnfma0zTGWzmvhnqUfAMLMompplq2XAEWTZOIKi5dwDBXwj86Yj+/TL6
	 Gl8Wfi0JDGmhd4cs4WzAl+hnwG3lQR33pehPIXN+igqQv7xf/vEOQWE4dCL4L1JbrPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797948;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IsbaNPUGBN02qcmDVSJDFhrtGJNoiM//qtEOg2tEFyU=;
	b=O94MULjg0D4rkbfAezA7BpsnZMuKpkfiMoZJfJpym3TQr8CyLYxFV7YIt2yW98Crjq9z
	 S0gQrtVacjctpoxGv8TOuHbPqgGt4BWb5OPSu71CwRAv7LN/36OSB4VjVQMUF7ER5ZL2g
	 raMTwzaZYiDp5CcrwzuSZDCeiVy7FS3d0EDLGLakuAEcKZ3osOmnd1YwURVxj6xyBhKHL
	 /fTa9WqnT9/+BT+HvtS09wIL+hNcOWs5T2z17fEEWcNReg2yfIUNxyjWLq5IoXoq/f8DH
	 IIPgayFXfhAtN4rE+f6Es2wQC9xx2XdR4TlXUzCMMU4Csi1i6cNaPwfuGKRPVxfwoYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPITGfSB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6280B606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 10:05:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPITGfSB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8B591F000CA;
	Fri,  1 Jan 2027 10:05:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798797947;
	bh=IsbaNPUGBN02qcmDVSJDFhrtGJNoiM//qtEOg2tEFyU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KPITGfSBRMFXuPyoLVUxWMNAUU/1LnjQhynwxyU45hZ4ASZOcsj7Oou1IVjMaFGj+
	 qy1d7qNgu2oUUMe7xVXzn9JTgiMmKcHs8MGU1dASj75GACoMjxKCg2+sPjDLsJL6KV
	 suhAP0iTI5pqKD4wvgEwn7RfLUqCTN25VoiGNQjyI12UyC+Fmkg3yRqAzrxZTLbJcq
	 o7clEwaEwLKOk5WS2mbcoFfAlMdVYbWYjifA2Z+OSUJIHpNI/LAuK3UoHCsQpreRFs
	 jsp8rL0xHwZMBI8D2q6gXQjyCCKpk+9+NH4o79fEmjdqldX85dPBaEPtinin0xibxO
	 wRA2/lqH9hU6A==
Message-ID: <sashiko-outbox-294648@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: intel-ish-hid: disable work items on client
 removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20270101093603.1855656-1-congnt264@gmail.com>
References: <20270101093603.1855656-1-congnt264@gmail.com>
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
Date: Fri, 01 Jan 2027 10:05:47 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] HID: intel-ish-hid: reset work re-arms event_cb and stalls
  remove()
- [Medium] HID: intel-ish-hid: 30s teardown stall in
  hid_ishtp_cl_remove()
- [Medium] HID: intel-ish-hid: resume_work disabled before
  ishtp_hid_remove()
--

commit c1495f12a921ea2a859ff21129a6eb8f361b6eee
Author: Cong Nguyen <congnt264@gmail.com>

HID: intel-ish-hid: disable work items on client removal

This commit disables client_data->work and client_data->resume_work
synchronously in hid_ishtp_cl_remove() before tearing down HID devices and
freeing the client.

> diff --git a/drivers/hid/intel-ish-hid/ishtp-hid-client.c b/drivers/hid/i=
ntel-ish-hid/ishtp-hid-client.c
> index 47cc2fb71810e..2c8dc7a1ccb5a 100644
> --- a/drivers/hid/intel-ish-hid/ishtp-hid-client.c
> +++ b/drivers/hid/intel-ish-hid/ishtp-hid-client.c
> @@ -845,6 +845,8 @@ static void hid_ishtp_cl_remove(struct ishtp_cl_devic=
e *cl_device)
>  			hid_ishtp_cl);
> =20
>  	dev_dbg(ishtp_device(cl_device), "%s\n", __func__);
> +	disable_work_sync(&client_data->work);

[Severity: High]
Can an in-flight hid_ishtp_cl_reset_handler() re-register device->event_cb
after ishtp_cl_device_remove() already cleared it, leaving a use-after-free?

ishtp_cl_device_remove() clears device->event_cb and cancels
device->event_work before calling hid_ishtp_cl_remove().  While
disable_work_sync(&client_data->work) waits, a running reset handler calls
hid_ishtp_cl_init() -> ishtp_register_event_cb(), which now succeeds:

CPU0                               CPU1 (unbound_wq)
ishtp_cl_device_remove()
  device->event_cb =3D NULL
  cancel_work_sync(&device->event_work)
  hid_ishtp_cl_remove()
    disable_work_sync(&client_data->work)
                                   hid_ishtp_cl_reset_handler()
                                     hid_ishtp_cl_init()
                                       ishtp_register_event_cb(...)
                                         device->event_cb =3D ish_cl_event_=
cb
                                   /* RX packet queues event_work */
    hid_ishtp_cl_deinit(...)
      ishtp_cl_free(hid_ishtp_cl)
                                   ishtp_bus_event_work()
                                     ish_cl_event_cb(device)
                                       ishtp_get_drvdata(device)
                                         <-- use-after-free

Neither hid_ishtp_cl_remove() nor ishtp_cl_device_remove() clears
device->event_cb, cancels device->event_work, or clears
cl_device->driver_data afterward.  A queued event_work then dereferences
the freed hid_ishtp_cl and client_data, or runs unmapped text on rmmod.

[Severity: Medium]
Does waiting synchronously on client_data->work here introduce a 30-second
(or longer) stall during device removal?

Once ishtp_cl_device_remove() clears device->event_cb, process_recv() can
no longer wake client_data->init_wait.  If hid_ishtp_cl_reset_handler() is
already waiting in ishtp_enum_enum_devices(), it sleeps 10 times for 3 * HZ
each while ignoring ishtp_cl_send() errors.

hid_ishtp_cl_reset_handler() also retries hid_ishtp_cl_init() up to three
times without checking for removal, extending the stall under
device_lock().  Signaling teardown and waking client_data->init_wait before
disable_work_sync() would let the reset worker exit promptly.

> +	disable_work_sync(&client_data->resume_work);
>  	ishtp_put_device(cl_device);
>  	ishtp_hid_remove(client_data);
>  	hid_ishtp_cl_deinit(hid_ishtp_cl);

[Severity: Medium]
Could disabling client_data->resume_work before ishtp_hid_remove() leave
client_data->suspended stuck true during HID teardown?

hid_ishtp_cl_resume() queues client_data->resume_work and returns 0 while
client_data->suspended is still true.  If driver removal runs before
resume_work executes, disabling both work items prevents anything from
clearing client_data->suspended or waking client_data->ishtp_resume_wait.

During ishtp_hid_remove(), child remove paths like
hid_sensor_custom_remove() -> sensor_hub_set_feature() hit
ishtp_hid_link_ready_wait() twice per request, stalling 5 seconds each time
and returning -EIO without sending sensor power-off reports.

Since hid_ishtp_cl_resume_handler() does not touch HID devices, moving
disable_work_sync(&client_data->resume_work) after ishtp_hid_remove() and
before hid_ishtp_cl_deinit() would avoid the regression while still
preventing the use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101093603.1855=
656-1-congnt264@gmail.com?part=3D1
