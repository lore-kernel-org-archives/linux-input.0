Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969432;
	b=h5MLd9h80si4WQqsMi4QCLwwKhhcd2PlWersAul+MAldwWInSRIq+9Lah0sR35rKZiIP
	 fb1ViSy5PfjjyhDXoh5buXdzsK0GxsRGtD8hZpnUv2bdkYsKWinEk8yrjuBN5sHpgb3yg
	 V38qhzIdUN/i2KgDiVOivc2dlNtATlOV0getjMjJIjk8+XhjDnDkndtC2mzyZtyX/Gv/r
	 mnp5lSsdtnjXnFp8UcKToTBl5woi7PWUX4i7R9egfxJmyUmQFDEnClN929p9G0Jd3I6UC
	 Bk9UAiPoZPykStlBXt9LnuZagPWSwQA89Dxqc44MgAKk+jlNAXUKOagjAAuusWlphdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969432;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rbMl3RuHZ5LTdayYj3k5vktf4QDdk8UwkVahz5wfmLw=;
	b=d4+ZtOzc+sDY87ya64vaSK5nJWH+l5jSVdp0U3m+/cFxGoROVYT+ACML1hzfmcjWEdLK
	 X7xvYUmK/onjTit7uIkEw77/Zb9h8+f1XhgkLTlgm4KNBKz5c2pyeIycXr+TT3qi2PjTr
	 1lVSeC1xrESXb/qSQNMjQgTJc2miDP3mZl59ggW+Bveh/mKk0u+mxl/aXyhBPJdA8Bgfk
	 TszDUa1SFANE3sRg4Qt4/uJySQAMa/6ltWWSoou4aIpk52e6o955a9HOChjgIWNFbC6RY
	 VEeIze2+GlUMmVDB9/vgRqvxwUDEzGyVHq2GD2Zu2BWCVpIBIZF5DQ1iu5u1Qk0TD3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=owes1BoP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B791C606A31A;
	Tue, 22 Dec 2026 19:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=owes1BoP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69CE61F000D9;
	Tue, 22 Dec 2026 19:57:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969432;
	bh=rbMl3RuHZ5LTdayYj3k5vktf4QDdk8UwkVahz5wfmLw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=owes1BoPF4rY+x+IhVqq3nt26vy0SwSQS6fNL2mjglHp7OMFeE9RtEUwH22nIoZrl
	 yKxqesJ1JS5H/jzcgJKNys6Qf3vioqCRTImJ1BTpCy1Bwx4gVtovsdDcEic2k5A3Nm
	 Qb+Hv2CKAECbVH9iP7GVzRolDvGkuHwXLoYLsdXVtJbPIG3fk+W6fF/NiN8tYMC9w/
	 0YVPw4LVP/hIGbPr+llGdm01iQXBIYcE0s33z7vcMcHKhQJ/SwXM/XL+f1Aehk5x60
	 UZMiMwHWkF2q3ExWfELCaghA5lnKT2n3cWP1BhXcTrv+Ux+LNYjHdkmi6ZwG+CZQ0p
	 0qFjJb8F5ThAQ==
Message-ID: <sashiko-outbox-284905@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 19/20] selftests/hid: test a device event on a refused
 report descriptor
Reply-To: sashiko-reviews@lists.linux.dev
To: bentiss@kernel.org
Cc: linux-input@vger.kernel.org, bpf@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261222-wip-hid-bpf-fixes-v1-19-dae7bfb60e48@kernel.org>
References: <20261222-wip-hid-bpf-fixes-v1-0-dae7bfb60e48@kernel.org>
 <20261222-wip-hid-bpf-fixes-v1-19-dae7bfb60e48@kernel.org>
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
Date: Tue, 22 Dec 2026 19:57:07 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] selftests/hid: commit message cites nonexistent kernel fix title
- [Low] selftests/hid: double pthread_join() and bad uhid_fd on early
  ASSERT failure
- [Low] selftests/hid: re-init of get_report_mtx and get_report_cond
  without destroy
- [Low] selftests/hid: race between uhid_create() and LOAD_PROGRAMS()
--

commit e1482c89c367445a81ec887a4848244393f9c947
Author: Yassine Ouamer <yassine.ouamer@proton.me>

selftests/hid: test a device event on a refused report descriptor

This commit adds a HID-BPF selftest that creates a uhid device with a
report descriptor refused by the HID core, attaches a struct_ops program
that fixes the descriptor and intercepts device events, and checks that an
injected event is seen and modified by the program.

> Without "HID: bpf: don't
> allocate an empty device event buffer", this oopses in
> dispatch_hid_bpf_device_event().

[Severity: Low]
Is this commit title stale?  No commit with that title exists in this
series or in git history; the fix is in commit "HID: bpf: protect the
device event buffer with hdev->bpf.srcu".

> diff --git a/tools/testing/selftests/hid/hid_bpf.c b/tools/testing/selfte=
sts/hid/hid_bpf.c
> index d777c53339a66..d49c04fe51a3a 100644
> --- a/tools/testing/selftests/hid/hid_bpf.c
> +++ b/tools/testing/selftests/hid/hid_bpf.c
> @@ -1261,6 +1261,79 @@ TEST_F(hid_bpf, test_device_event_oversized_report=
_zero_size)

[ ... ]

> +TEST_F(hid_bpf, test_rdesc_fixup_refused_device_event)
> +{

[ ... ]

> +	uhid_destroy(_metadata, &self->hid);
> +	pthread_join(self->hid.tid, &uhid_err);
> +	close(self->hid.uhid_fd);
> +	self->hid.pid =3D 0x0a37;
> +	self->hid.uhid_fd =3D open("/dev/uhid", O_RDWR | O_CLOEXEC);
> +	ASSERT_GE(self->hid.uhid_fd, 0) TH_LOG("open uhid-cdev failed");

[Severity: Low]
Can an early ASSERT failure here cause FIXTURE_TEARDOWN(hid_bpf) to
double-join self->hid.tid and write to a bad uhid_fd?

Every failed ASSERT_* runs FIXTURE_TEARDOWN(hid_bpf) via __bail() before
abort(), and teardown unconditionally calls uhid_destroy() and
pthread_join(self->hid.tid, &uhid_err).  If any assertion fails between
this pthread_join() and uhid_start_listener() below (such as open() or an
assertion inside LOAD_PROGRAMS(progs)), teardown joins the already-joined
self->hid.tid a second time, and on open() or pthread_create() failure it
also writes UHID_DESTROY to -1 or a closed descriptor.

Tracking whether the listener thread is active and whether uhid_fd is
valid before teardown cleans them up, or using a separate fixture, would
avoid both issues.

> +	err =3D uhid_create(_metadata, self->hid.uhid_fd, self->hid.dev_id, sel=
f->hid.bus,
> +			  self->hid.vid, self->hid.pid, refused_rdesc, sizeof(refused_rdesc));
> +	ASSERT_OK(err) TH_LOG("create uhid device failed");
> +	self->hid.hid_id =3D get_hid_id(&self->hid);
> +	ASSERT_GT(self->hid.hid_id, 0) TH_LOG("Could not locate uhid device id"=
);
> +
> +	LOAD_PROGRAMS(progs);

[Severity: Low]
Can LOAD_PROGRAMS(progs) race with uhid_device_add_worker() still running
device_add()?

uhid_create() schedules uhid_device_add_worker() asynchronously, and
device_add() creates the sysfs uevent file read by get_hid_id() before
calling bus_add_device() and dev_set_ready_to_probe():

test                               kworker
uhid_create()
  schedule_work(&uhid->worker)
                                   uhid_device_add_worker()
                                     device_add()
                                       device_create_file(...uevent)
get_hid_id()  /* sees uevent */
LOAD_PROGRAMS(progs)
  hid_bpf_reg()
    hid_get_device()               <-- -EINVAL before bus_add_device()
                                       bus_add_device()
                                       dev_set_ready_to_probe()

If hid_bpf_reg() instead runs between bus_add_device() and
dev_set_ready_to_probe(), hid_bpf_reconnect() -> device_reprobe() ->
__driver_probe_device() returns -EPROBE_DEFER (ignored by hid_bpf_reg()),
and open_hidraw() can exhaust its 50-microsecond retry window before
bus_probe_device() creates the hidraw node.

> +
> +	err =3D uhid_start_listener(_metadata, &self->hid);
> +	ASSERT_OK(err) TH_LOG("could not start udev listener");

[Severity: Low]
Does this re-initialize self->hid.get_report_mtx and
self->hid.get_report_cond without destroying them first?

FIXTURE_SETUP(hid_bpf) already called setup_uhid() ->
uhid_start_listener(), which initializes both primitives.  Calling
pthread_mutex_destroy() and pthread_cond_destroy() after joining the
first listener thread avoids re-initializing active POSIX primitives.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-wip-hid-bp=
f-fixes-v1-0-dae7bfb60e48@kernel.org?part=3D19
