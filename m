Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969005;
	b=cxtYuiEBSEH/LXtDY1S7PBWH2N5/zDRHvH2SixXHuqRNrSZcaBO90tlvdylkC6tPRWUj
	 I3OFHIF5ynssewbp+LBqypXk3p1yW5MH3INieRm23H5uQXvjAjnF0rPV+noGyQJuFBauH
	 hePqvhifv6F+jx7X1moznnXqM6MHA8+lUOfZaqxvHlDDAGMB92hajxIn3HPmeYXuDkeZw
	 te1w57tNgouSA4wKDdA14Z3eHqn8xJx78rLaeYHcu8JcypFHlnP7/h7OShFEYqZ6nsQ5j
	 bvWAZlMFjiqdYoj9LRnmRNROfUxKrKM/RMYJde65COcdRQHhVHpQcWQqftZN3X06p3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969005;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w8PCwSwhIRi3fxr8rN9Q33vsRoTrhjUTr2bCj4OVufI=;
	b=lnRLTMDhGwk5g1JbYikqD8MUAaiusL3gD5xMYaROkwJJiSmkJUbctvXbE7VD9Vfr0gAc
	 B/jYoUIncCA5diylbRPZbwhxeBAuhYpNYk2sCqWHsH0ZSL+Bw6KosbLHPo1xujLb7HMhJ
	 wrPMnaKLTh5xan66jlJQXyPkJ6gVqwYaXG8khXEw6a5kWwHRBDrhMdLN5dBjwexLNRVZP
	 +JhCv8Cj+LaqXCsZPNraPpf4EqSSEhWSy/rx8UIK3b7ABDjsvbFF+DNfRxOUzT6iPjwq0
	 bJuWPhirTeKu/gcQ7YIksA8CPBJ2WkFJ6G1QPaJ1Ak3UUsms9PfAVm3Z2W0Epy2EtIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSQpn04I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3944F606A31A;
	Tue, 22 Dec 2026 19:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSQpn04I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 514241F000D9;
	Tue, 22 Dec 2026 19:50:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969005;
	bh=w8PCwSwhIRi3fxr8rN9Q33vsRoTrhjUTr2bCj4OVufI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dSQpn04IWVQiklP4dBHmwpSxwUlOdjK6HAGJiNwr6I2BeWojBUlPeJ6kZLUq/0CTR
	 BD3BhYsf4EpCl9pOdRmtZKL+pcCZzaDLT8SoEvEm/B12UeNYG+xSoDYuboMfSPg4uy
	 WnqZUvoDTvbsa/PsYYX5AAVLbiE8XfHXHAV8C277RK2UvTph8heZLPpkW6pUPU6hLg
	 GGG8uw0gWX6uT/WgAdyk23cIe6J+C/DTR6aErd/q1SIGwgamUFr1FIh5h70+mSz+JD
	 knbhjrz31SSiZdUFoOSqlq6cBMhwo1Au7n7hyNwjlxIoi/wggSKVImKXQ7BalVgXcF
	 N319H8WoLQ7BQ==
Message-ID: <sashiko-outbox-284895@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/20] selftests/hid: test unbind and detach racing
 HID-BPF users
Reply-To: sashiko-reviews@lists.linux.dev
To: "Benjamin Tissoires" <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, bpf@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261222-wip-hid-bpf-fixes-v1-11-dae7bfb60e48@kernel.org>
References: <20261222-wip-hid-bpf-fixes-v1-0-dae7bfb60e48@kernel.org>
 <20261222-wip-hid-bpf-fixes-v1-11-dae7bfb60e48@kernel.org>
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
Date: Tue, 22 Dec 2026 19:50:03 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/hid: unbind_hid_device() uses PATH_MAX without
  including limits.h
- [Low] selftests/hid: early ASSERT_* bails to teardown before joining
  worker threads
--

commit faa9444d91ee325f24c1c63ba765c4fb5030b31b
Author: Benjamin Tissoires <bentiss@kernel.org>

selftests/hid: test unbind and detach racing HID-BPF users

This commit adds two selftests verifying that unbinding a HID device waits
for in-flight hid_bpf_hw_request() calls and that detaching a
hid_device_event program waits for running invocations to finish.

> diff --git a/tools/testing/selftests/hid/hid_bpf.c b/tools/testing/selfte=
sts/hid/hid_bpf.c
> index 8c41ebfb85e42..c73d70835b4e4 100644
> --- a/tools/testing/selftests/hid/hid_bpf.c
> +++ b/tools/testing/selftests/hid/hid_bpf.c
> @@ -1010,6 +1010,187 @@ TEST_F(hid_bpf, test_rdesc_fixup_change_uniq_name=
_phys)

[ ... ]

> +static int unbind_hid_device(struct uhid_device *hid)
> +{
> +	char path[PATH_MAX], name[32];

[Severity: Low]
Does hid_bpf.c include limits.h for PATH_MAX?  None of the headers in its
include chain explicitly include limits.h, so this only builds on glibc via
dirent.h and fails to compile on musl or other POSIX-strict C libraries.

Adding #include <limits.h> (or sizing path for the fixed sysfs path) would
avoid the build failure.

[ ... ]

> +	err =3D pthread_create(&request_tid, NULL, raw_request_thread, &request=
);
> +	ASSERT_EQ(err, 0) TH_LOG("could not start the request thread: %d", err);
> +
> +	ASSERT_TRUE(uhid_wait_get_report(&self->hid)) TH_LOG("the request never=
 reached uhid");
> +
> +	err =3D pthread_create(&unbind_tid, NULL, unbind_thread, &unbind);
> +	ASSERT_EQ(err, 0) TH_LOG("could not start the unbind thread: %d", err);
> +
> +	/* give the unbind one second to (wrongly) complete */
> +	unbound_during_request =3D wait_for_flag(&unbind.done, 1000);
> +
> +	ASSERT_OK(uhid_get_report_reply(_metadata, &self->hid));
> +
> +	pthread_join(request_tid, NULL);
> +	pthread_join(unbind_tid, NULL);

[Severity: Low]
Can an early ASSERT_* failure here run fixture teardown while the worker
threads are still active?

A failing ASSERT_* calls __bail() and invokes FIXTURE_TEARDOWN(hid_bpf)
without returning to pthread_join():

main thread                          raw_request_thread
pthread_create(&request_tid, ...)
ASSERT_TRUE(uhid_wait_get_report())
  __bail() -> FIXTURE_TEARDOWN()
    detach_bpf(self)
      hid__destroy(self->skel)
      self->skel =3D NULL
                                     bpf_program__fd(
                                       args->self->skel->progs...)
                                       <-- use-after-free / NULL deref

The same issue occurs if the second pthread_create() or
uhid_get_report_reply() assertion fails, and in
test_unreg_race_device_event() if the slow_event_entered assertion fails
before pthread_join(tid, NULL) while input_event_thread() uses self->hid.

Crashing during teardown can mask the original test failure diagnostics;
unblocking and joining the worker threads before asserting would avoid the
race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-wip-hid-bp=
f-fixes-v1-0-dae7bfb60e48@kernel.org?part=3D11
