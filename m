Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968765;
	b=LZ5CNi36AJ4rq0duxvNbr15zlqsKM3SN9boSjUaNd/0DfRBdTT2M+x+nSYRPnrbrP9ic
	 3vXu9/i/n4aK79W+nEQccZUgHCaNXw9ocaz30XJC0C87cC3DYSNziRRBgEVuCd7kun+fH
	 ivjOFd6Ri88HQB2lnaLZiZZTTtKPfjYDW37m8wQpMy/hv6yYgAx+y+O2gVzmYPxRRAZzA
	 6ULkUxPD6FFblxnSMfcSPdcrzdEhbAUuv7epJHDjiWsRU/H5eLMJjeGkB6NAay7F8NFDv
	 WjFBWkFzUEG7qjr71VWurobq0ijTE3uMjPEvMJV77kx7SRpnZ3/NSkTJJ4wzrL0LHLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968765;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mhPhAuIRaknAarh1XzSUogsxJvLXMHj/9y/HEtHWTYo=;
	b=1vcx569+OPe5v87Uis/bgI2IfaA6cE8TEv5ZLogIcZFMbMpWUDjOhkv4t9vKbzjtj93m
	 x6i21IwnnOtDuYqHH4RFO+vrQuqhQynqlXBJUDgqf0YikiOSc4eO4y34E5Xfs2iDAtfbt
	 NHfyoueLeDubukkuppZV258C/QAFmcJTMxwG8YGSK4R1KldpwgHPPRb24lQAjANk6ePiA
	 HSs+T9JdC3qrx/KGoPA4EkUu9efUYRiS+zbLDkqZxqANhVwYEuHhl4zPDcuDyJKkGmoiy
	 bzRLEMdJFNLHbxqzaPISwYa0P+FnFxTReb2cREMfa7/HCaZxcgArFqfBI9ZEyUpbryA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WtzVWotN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEFDC606A339;
	Tue, 22 Dec 2026 19:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WtzVWotN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B25B1F000D9;
	Tue, 22 Dec 2026 19:46:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968765;
	bh=mhPhAuIRaknAarh1XzSUogsxJvLXMHj/9y/HEtHWTYo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WtzVWotNNXWD95ER55+B1P++bntV1IFHRWhz5pyBB0aojI/LglvmoEe2zY6WtrS0W
	 6d81sYIXOewdOsydc1UldSO4mMIFs+mNDIEgz6d+eMXnLE184L36GZPzgzgjDkq5qT
	 Tipne0H4g8om+jXLYqBOH1PYThenLRVggB8JOnULsAEg21hN5JYUOyysdp4GHcEVi6
	 zFO5M2yYihGmisymVoClpQ66hoGSMHixbzX44TxI1JfiVMH3chLlpnsupyHkYSyspG
	 DSYeVeVPz8QKGNRc5/4N3VrThMeBEEbz/AmfDU+TPjBRDpILLjWbewGbr/9416tgVZ
	 mzFeZutUpCcGQ==
Message-ID: <sashiko-outbox-284888@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/20] HID: bpf: test the device lifetime in KUnit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Benjamin Tissoires" <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, bpf@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261222-wip-hid-bpf-fixes-v1-9-dae7bfb60e48@kernel.org>
References: <20261222-wip-hid-bpf-fixes-v1-0-dae7bfb60e48@kernel.org>
 <20261222-wip-hid-bpf-fixes-v1-9-dae7bfb60e48@kernel.org>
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
- [Low] HID: bpf: wrong function name in
  hid_bpf_test_reg_after_destroy() comment
--

commit 901f4c4356f8f42a9ee9ae63fa7ebccc4ba970b8
Author: Benjamin Tissoires <bentiss@kernel.org>

HID: bpf: test the device lifetime in KUnit

This commit adds KUnit tests exercising HID-BPF device lifetime edge cases
around hid_destroy_device(), including registration after destruction,
repeated destruction with an attached program, SRCU usability while pinned,
and hid_bpf_hw_request() on a destroyed device.

> diff --git a/drivers/hid/bpf/hid_bpf_kunit.c b/drivers/hid/bpf/hid_bpf_ku=
nit.c
> index 7d7d4df71bca5..810e3ada71835 100644
> --- a/drivers/hid/bpf/hid_bpf_kunit.c
> +++ b/drivers/hid/bpf/hid_bpf_kunit.c
> @@ -277,6 +277,97 @@ static void hid_bpf_test_device_event_after_reg(stru=
ct kunit *test)

[ ... ]

> +/*
> + * hid_destroy_device() calls hid_bpf_destroy_device() before
> + * hid_destroy_device(), which removes the device from the bus: in betwe=
en,
> + * hid_bpf_reg() still finds the device. It must refuse it.
> + */
> +static void hid_bpf_test_reg_after_destroy(struct kunit *test)

[Severity: Low]
Should the second hid_destroy_device() in this comment be
hid_remove_device()?  In drivers/hid/hid-core.c, hid_destroy_device()
calls hid_bpf_destroy_device() followed by hid_remove_device(), which
removes the device from the bus.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-wip-hid-bp=
f-fixes-v1-0-dae7bfb60e48@kernel.org?part=3D9
