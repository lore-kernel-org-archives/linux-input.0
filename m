Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098547;
	b=NjSZoypCcgEabub6ly1B2jKcrbkf/8hEegbFdVI4VftXjym+YNaEyit2HJnnzzxAwhn+
	 iRodZfUISX5w4Ry5BagCECKe1BgbiGDTFc8Rx3VgSMGqdZSixgY15gEnitVqRHyuSKZX9
	 nbJBnvb6aKpMr8RM57eRB6BniMsGWmHucyahmC5l8Eh6HS64hcxWOhQOecmVPOmLZaOpf
	 Y3g8xPB2a9AW/21sdz3AE6hDCSMpes9Vt2QP4N+SByMal2vq2fZ/U5wQzSYhm1f2mF10Z
	 afe6hdIMqmjIVk85a5yRrQXsU0PViGXQfDuHNYx2ZziT32Oi8kKYtqEjK3JDK8N9hUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098547;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bkDCiH4KNCjVzjm2rQaCp/z5bBzUo8OkVreXyONJmG8=;
	b=H7iSWb9toxG0UjARmWADc5gzqqWKBB0i9PvMhTalHfKkggAMsd3gFyRItz4oW0WKzdO5
	 sn7ftHkmYSIKkHOw0efJVRzK8yOocWFd/RAXQeQw6auKAcrqGPmzQGP7ciX6VjkAMEBpa
	 M4KKjbGxO1OWSc2OvyOV5GCRuKq/mXmsSQWOuYWB7l3DUH4kgNUvQDTXG/0k9kA+ikudb
	 h8vAE2Mf7lh5ihWWA5aT8XVzvV6wFWqdXK213R7qSKu0D+kJezzlZzdabwyLdniLCgYqK
	 A4+a/38j/as7194cZW6lO/Q7N7PBPD3R8DtI+NpvacSZf7glTnOpl7c8WzGDdXv6DJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QjqA67qB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F62F606A326
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 07:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QjqA67qB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C6BC1F000DA;
	Thu, 24 Dec 2026 07:49:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798098547;
	bh=bkDCiH4KNCjVzjm2rQaCp/z5bBzUo8OkVreXyONJmG8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QjqA67qByUfWofNVy8f8O9Iwn/8Z0DXp3dFaz3bHSgobfdmy4MpIJSLNGgw4OLego
	 pVO42lb41fcn3uStQIN4zU3K+n3bKWjxHnBJDBSe304Bx9sl+oXvVlYN2ZZF6IpXoh
	 BjpTQpfG7SBv6+TO3iONiIG1N2/n34Nl6H/zumsh+me5n9R0ZhHAfgeleZfD1fTdad
	 IA2tpfXwEbdsWlgjhL2laULmv36NcZE4GkgP/BpjjDVyKta2H5gqpMDa8tdKcH/lk7
	 ubTaa7KUv1359jRcukmmMedsddmCgbBX2j3T0z9mJhYTL7MG3SytElsiX3Lfp9Tboi
	 xZvYvq0ANWOWg==
Message-ID: <sashiko-outbox-287025@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: intel-ish: clear raw report state after wait
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261224073556.1581806-1-shawnq1@163.com>
References: <20261224073556.1581806-1-shawnq1@163.com>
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
Date: Thu, 24 Dec 2026 07:49:06 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] HID: intel-ish: INTEL_ISH_HID_KUNIT_TEST breaks vmlinux link
  when KUNIT=3Dm
- [Medium] HID: intel-ish: unserialized requests and SET_REPORT wipe
  active raw_buf
- [Low] HID: intel-ish: missing raw_buf_lock kernel-doc in struct
  ishtp_hid_data
--

commit c3388d1ab1fb7cafd85f94d2199fa06dc321824e
Author: Shawn Shao <shawnq1@163.com>

HID: intel-ish: clear raw report state after wait

This commit adds a spinlock and helper functions to clear raw GET_REPORT
buffer state after hid_hw_wait() returns, along with a KUnit test for the
raw report buffer lifecycle.

> diff --git a/drivers/hid/intel-ish-hid/Kconfig b/drivers/hid/intel-ish-hi=
d/Kconfig
> index 568c8688784e7..aeb6844bc769a 100644
> --- a/drivers/hid/intel-ish-hid/Kconfig
> +++ b/drivers/hid/intel-ish-hid/Kconfig
> @@ -16,6 +16,16 @@ config INTEL_ISH_HID
> =20
>  	  Say Y here if you want to support Intel ISH. If unsure, say N.
> =20
> +config INTEL_ISH_HID_KUNIT_TEST
> +	bool "KUnit tests for Intel ISH HID" if !KUNIT_ALL_TESTS
> +	depends on KUNIT && INTEL_ISH_HID=3Dy
> +	default KUNIT_ALL_TESTS
> +	help
> +	  Test the raw HID report buffer lifecycle for the Intel ISH HID
> +	  transport. A delayed report must be ignored after raw_request()
> +	  returns, and an active response must copy no more than the caller's
> +	  buffer size. These tests run without ISH hardware.

[Severity: Medium]
Does this break the vmlinux link when CONFIG_KUNIT=3Dm and
CONFIG_INTEL_ISH_HID=3Dy?

KUNIT is tristate, so KUNIT && INTEL_ISH_HID=3Dy evaluates to m and still
allows bool INTEL_ISH_HID_KUNIT_TEST=3Dy (and selects it via
CONFIG_KUNIT_ALL_TESTS=3Dm).  Because ishtp-hid-client.o is built into
vmlinux, ishtp_hid_raw_report_lifetime_test() then references KUnit
assertion symbols that live in kunit.ko.  Changing the dependency to
KUNIT=3Dy && INTEL_ISH_HID=3Dy avoids this.

[ ... ]

> diff --git a/drivers/hid/intel-ish-hid/ishtp-hid.c b/drivers/hid/intel-is=
h-hid/ishtp-hid.c
> index 6e255b1bc7215..400bebf4dcfad 100644
> --- a/drivers/hid/intel-ish-hid/ishtp-hid.c
> +++ b/drivers/hid/intel-ish-hid/ishtp-hid.c

[ ... ]

> @@ -63,13 +64,14 @@ static int ishtp_raw_request(struct hid_device *hid, =
unsigned char reportnum,
>  	if (rtype =3D=3D HID_OUTPUT_REPORT)
>  		return -EINVAL;
> =20
> +	if (reqtype =3D=3D HID_REQ_GET_REPORT)
> +		ishtp_hid_raw_request_begin(hid_data, buf, len);
> +	else
> +		ishtp_hid_raw_request_begin(hid_data, NULL, 0);
> +
>  	hid_data->request_done =3D false;
>  	switch (reqtype) {
>  	case HID_REQ_GET_REPORT:
> -		hid_data->raw_buf =3D buf;
> -		hid_data->raw_buf_size =3D len;
> -		hid_data->raw_get_req =3D true;
> -
>  		hid_ishtp_get_report(hid, reportnum, rtype);
>  		break;
>  	case HID_REQ_SET_REPORT:

[Severity: Medium]
Can a concurrent SET_REPORT or GET_REPORT wipe or overwrite an in-flight
hid_data->raw_buf?

HID core does not serialize raw_request() or request() per hid_device:
hidraw_ioctl() holds a shared down_read(&minors_rwsem), and hid-sensor-hub
only holds its own mutex.  raw_buf_lock protects individual field updates,
not the full request-and-wait lifecycle.

Unlike before this patch, both ishtp_raw_request() (even before kzalloc()
can fail with -ENOMEM) and ishtp_hid_request() now clear raw_buf on
HID_REQ_SET_REPORT:

CPU0                                CPU1
ishtp_raw_request(GET_REPORT)
  ishtp_hid_raw_request_begin(buf)
  hid_ishtp_get_report(...)
  hid_hw_wait()
                                    sensor_hub_set_feature()
                                      ishtp_hid_request(SET_REPORT)
                                        ishtp_hid_raw_request_begin(NULL)
                                          <-- wipes active raw_buf
                                    process_recv()
                                      ishtp_hid_raw_report_copy()
                                        <-- diverts to hid_input_report()
                                      ishtp_hid_wakeup()
ishtp_raw_request() returns len     <-- caller gets unwritten buffer

Two concurrent raw GET_REPORT calls also overwrite raw_buf and
request_done, copying the first response into the second caller's buffer
and waking both waiters with the first caller's buffer unwritten.

Finally, calling ishtp_hid_raw_request_begin() before
hid_data->request_done =3D false reverses the previous order, so a late
response arriving between them can copy stale bytes into buf before
request_done is reset to false.

[ ... ]

> diff --git a/drivers/hid/intel-ish-hid/ishtp-hid.h b/drivers/hid/intel-is=
h-hid/ishtp-hid.h
> index 2bc19e8ba13e4..80ed2867c86c0 100644
> --- a/drivers/hid/intel-ish-hid/ishtp-hid.h
> +++ b/drivers/hid/intel-ish-hid/ishtp-hid.h

[ ... ]

> @@ -162,11 +164,18 @@ struct ishtp_hid_data {
>  	wait_queue_head_t hid_wait;
> =20
>  	/* raw request */
> +	spinlock_t raw_buf_lock;
>  	bool raw_get_req;
>  	u8 *raw_buf;
>  	size_t raw_buf_size;
>  };

[Severity: Low]
struct ishtp_hid_data has a kernel-doc comment above it, but @raw_buf_lock
is not documented there, which triggers a W=3D1 / scripts/kernel-doc warnin=
g.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224073556.1581=
806-1-shawnq1@163.com?part=3D1
