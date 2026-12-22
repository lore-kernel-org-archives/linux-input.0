Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968764;
	b=LPZztOjUpoC39l9ZIhv/roPA1R7/jp037CTVCHTVF4BcoRbu7+lrndC+lev6igArXosR
	 RsPh6NMO/cCLRmUERDg7YGhDshnQmZHbLbTC5bCUuKTs5Vcjdijr+gjQtik3EUBDFwUOT
	 Q4jjKa+4YvZJt6jKBpLmz8bubTI1eJrNDrwTRdsoQLh0UVfHH4nJm9lGayuzEcbwXCr2e
	 7hhA4D1M1wxOkJC4KGrKBHWiJkFJ6Che1LBnfRRC4l5uJGcjHDM64juA37Y8JnT4Q9ZT0
	 0pU0pxi0yE7JZBtW3vjRa2+cogrqmuTpI5WDBze/W1SD1zrOWCJErEgrwulzhsu2PAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968764;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qZla/cTzukJn7CgyT3PJOnrUrDuWjZFAHnSzuE5imSQ=;
	b=rX772b2bnJNTzAine5Z8xk4GC9SX4MVIBdHoZ+dr3ZqeEZtddgSv1M7Yt4grB1O9ieSg
	 UWOG5Lfd/34cwYbUb9YXTanTMEczAydqoYabRTlDP6WBkMkPblF9GjfH3y5O/EebivNjq
	 kz3PkNCgkIPmfmoXyU9r2+IDE8nRcseMicvrSD/pYGZCC5WV6RHLflRmgVWESpzJJBS45
	 kl0ms5nbtidV+liwmQvQBJSa+uZtM2uFzZleWs7Y0pwjkwz401lM9uvSBfFCjY7RnP4aB
	 o8ntte89XoHGoGbDR6C7BeQveM6tssx5VFAY162rjgD9Kv8Ayq+OZ81BwSv8ZIs/hMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksxw+fLp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC29606A31A;
	Tue, 22 Dec 2026 19:46:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksxw+fLp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A9091F000D9;
	Tue, 22 Dec 2026 19:46:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968764;
	bh=qZla/cTzukJn7CgyT3PJOnrUrDuWjZFAHnSzuE5imSQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ksxw+fLps+Q/tc3i4kbo7GeVySJDbCVOFF+1t2waahX/hknk+oPEkW8zwfLJ9kCsH
	 Fq45hUZY/9MMNo4hoI6DcClbzjbkSyZ3RIMP3pgtqe2SnqQTYSmK8k0eWtdPbH3axT
	 Hv0ii18hRdnbjey70a83q2uid+e+nEhiPLHSILLqIWSNmIKwN7MZyALjf043MY+M/f
	 SmeTi/PMEHxvWfSAwvEZsd3yGg+aCjZjouGJTBg4o4vs7qtmszCbZKYCUaiqiHiZz2
	 vQqDSWTmThDpw+hz2Or48KTuskY0WivbFF71kV6lcEO4EOiRq8S5bclixDPpTJjg6j
	 cGW947cnC0Olg==
Message-ID: <sashiko-outbox-284887@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/20] HID: bpf: add KUnit tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Benjamin Tissoires" <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, bpf@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261222-wip-hid-bpf-fixes-v1-1-dae7bfb60e48@kernel.org>
References: <20261222-wip-hid-bpf-fixes-v1-0-dae7bfb60e48@kernel.org>
 <20261222-wip-hid-bpf-fixes-v1-1-dae7bfb60e48@kernel.org>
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
Date: Tue, 22 Dec 2026 19:46:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: bpf: missing HIDRAW and HID_GENERIC=3Dy dependencies for
  HID_BPF_KUNIT_TEST
--

commit 0ee8fd5f3965c75aa41322c0ddf63ea20d0e349e
Author: Benjamin Tissoires <bentiss@kernel.org>

HID: bpf: add KUnit tests

This commit adds a built-in KUnit test suite for HID-BPF that registers a
fake vendor-defined HID device and exercises the HID-BPF context and
kfuncs directly from C.

> diff --git a/drivers/hid/bpf/Kconfig b/drivers/hid/bpf/Kconfig
> index d65482e02a6c2..d4d9cc4bd904e 100644
> --- a/drivers/hid/bpf/Kconfig
> +++ b/drivers/hid/bpf/Kconfig
> @@ -13,4 +13,16 @@ config HID_BPF
> =20
>  	For documentation, see Documentation/hid/hid-bpf.rst
> =20
> +config HID_BPF_KUNIT_TEST
> +	bool "KUnit tests for HID-BPF" if !KUNIT_ALL_TESTS
> +	depends on HID_BPF && HID=3Dy && KUNIT=3Dy
> +	default KUNIT_ALL_TESTS

[Severity: Medium]
Should HID_BPF_KUNIT_TEST also depend on HIDRAW and HID_GENERIC=3Dy?

hid_bpf_test_create_device() asserts hdev->driver is non-NULL right after
hid_add_device(), expecting hid-generic to bind synchronously when this
built-in suite runs at boot.  Because HID_BPF_KUNIT_TEST defaults to
KUNIT_ALL_TESTS, it can be enabled when HIDRAW is n or HID_GENERIC is m.

When HID_GENERIC is not built-in, it is not registered on the HID bus yet.
When HIDRAW is disabled, hid_connect() fails with -ENODEV because no other
listener claims this BUS_VIRTUAL vendor-defined device.  Either way,
hdev->driver stays NULL and the test fails at boot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-wip-hid-bp=
f-fixes-v1-0-dae7bfb60e48@kernel.org?part=3D1
