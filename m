Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968858;
	b=z6ppZPZ0xr1IEAgYPHsHL5+YiwkOea46JGWOrMsqnWgTa6nZlSDn2Qyj2ERR223rl7Q4
	 pBAzFR9fvyBwlIn83suD2+ewLoSm1MazL9IFoA343asBylmUJS6qD8pkk7TgT5o96BFGC
	 zVieBhVmMHlnESTPjSM0xjg90phVyKY7xu+jIjQncL5eSxmO2UCC9AVO0dw2BmKosGUYu
	 CLYsmVYpn+en3AK9OrknQtFcvYIL/lXT6BFdzKjgpgyMA/yROosq+8Nr7pT/5IA4o2xl0
	 ZrqSoWyjFmzTqa4g2C6kT2MxK8KQilpK5JseyoVF0XBespfxuEJoaz+fW6KM5X27tdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968858;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lI8bzoK8hx1y+RB9gJa4bhZKn6Xg4KBU9iP2F476AUw=;
	b=ia9cbDJaT8Tt4LfLOY2Fpn9AYQcn242XqmM8HCO3oBurdKSK8SBNOcoxNCQ3e9VrC8oq
	 IA9Pa+m0ZWVNP6quaSo+pY8v0EG0OG4xaRIn+YZZU8gj0n5Y3VWY4tc03PH8c+DvIm5VT
	 aOUNjAKw9+BHHcah+HRUFfs23lBINQT79CWOV5dHPKISNT8+JcQRorjYz0IryyLHQG1gh
	 TywqXYZlKapMdABWGuniHNheqjcLgr0qXZn+M0fi7pYNrhButkWXPAiH78FwpahAKUsQb
	 iBSit/78L22raV0d4flXS5MoENGYkf4ix/PJ1IlRu3724ndvJHjzaliPL0StJ4N/fUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jYr+xX+v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21ED4606A31A;
	Tue, 22 Dec 2026 19:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jYr+xX+v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B008D1F000D9;
	Tue, 22 Dec 2026 19:47:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968857;
	bh=lI8bzoK8hx1y+RB9gJa4bhZKn6Xg4KBU9iP2F476AUw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jYr+xX+vj+G1yAMP77HDrV9ZSfnF0r0lXmqzWsEgghVYsahzi/Y7hgDkIN+Axy0HH
	 no7blWO13dTlThZWhq5ODrvfeTlr/FFRC5OWvOdrUtMZcvL8TZivE/VSNUStP3frG3
	 4sChKJAenZNhfqcPM4MmFd9JQUFAaRyurSoUY1ygSfHE4eUxPycAds0J0hZ1cbyy6E
	 nRGDk63SNVIqQgLTscTC+fYLIcbwIMw0wui25+eeFEiKQAHVHxs+EItiWkpFt0wVfc
	 nCsO1jDPCO8S77isHY2ikmRSOPpcTAKSaJuXQQrOYbXXzhh3fT8KKxf2Ntar8ycDxg
	 +SOxSOb4NZV8g==
Message-ID: <sashiko-outbox-284890@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/20] HID: bpf: test the kfuncs on an unbound device in
 KUnit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Benjamin Tissoires" <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, bpf@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261222-wip-hid-bpf-fixes-v1-10-dae7bfb60e48@kernel.org>
References: <20261222-wip-hid-bpf-fixes-v1-0-dae7bfb60e48@kernel.org>
 <20261222-wip-hid-bpf-fixes-v1-10-dae7bfb60e48@kernel.org>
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
Date: Tue, 22 Dec 2026 19:47:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: bpf: missing release-acquire ordering on
  hdev->bpf.started
--

commit b1c509933e6810ec168514cab6edc9f61bb7ffa8
Author: Benjamin Tissoires <bentiss@kernel.org>

HID: bpf: test the kfuncs on an unbound device in KUnit

This commit adds a KUnit test that unbinds a HID device driver while a
HID-BPF context is held, verifies that hid_bpf_hw_request(),
hid_bpf_hw_output_report(), and hid_bpf_try_input_report() return
-ENODEV, and then rebinds the driver and checks that
hid_bpf_hw_request() succeeds again.

> diff --git a/drivers/hid/bpf/hid_bpf_kunit.c b/drivers/hid/bpf/hid_bpf_ku=
nit.c
> index 810e3ada71835..200aa427603b8 100644
> --- a/drivers/hid/bpf/hid_bpf_kunit.c
> +++ b/drivers/hid/bpf/hid_bpf_kunit.c
> @@ -368,6 +368,41 @@ static void hid_bpf_test_hw_request_after_destroy(st=
ruct kunit *test)
>  	KUNIT_EXPECT_EQ(test, ret, -ENODEV);
>  }
> =20
> +/*
> + * Unbinding the driver stops the transport and frees the reports: the
> + * kfuncs must refuse the device until a driver is bound again.
> + */
> +static void hid_bpf_test_kfuncs_after_unbind(struct kunit *test)
> +{
[ ... ]
> +	KUNIT_ASSERT_EQ(test, 1, device_attach(&hdev->dev));
> +	KUNIT_ASSERT_NOT_NULL(test, hdev->driver);
> +
> +	KUNIT_EXPECT_EQ(test, 2, hid_bpf_hw_request(ctx, buf, sizeof(buf), HID_=
FEATURE_REPORT,
> +						    HID_REQ_GET_REPORT));
> +	KUNIT_EXPECT_EQ(test, buf[1], HID_BPF_TEST_FEATURE_VALUE);
> +}

[Severity: Medium]
Is the rebind path exercised here missing release-acquire ordering on
hdev->bpf.started (introduced earlier in this series in commit "HID: bpf:
keep the kfuncs away from a stopped device")?

On weakly ordered architectures such as arm64, hid_bpf_start_device()
publishes hdev->bpf.started with a relaxed WRITE_ONCE(), and
hid_bpf_device_usable() reads it with a relaxed READ_ONCE().  Because
srcu_read_lock() does not order loads after the started check and a
control dependency does not order subsequent loads, a concurrent kfunc
caller can observe started as true before report parsing or transport
startup stores become visible:

CPU0                                CPU1
device_attach()
  hid_open_report()
  hid_hw_start()
    ll_driver->start()
    hid_bpf_start_device()
      WRITE_ONCE(bpf.started, true)
                                    hid_bpf_hw_request()
                                      guard(srcu)(&bpf.srcu)
                                      hid_bpf_device_usable()
                                        READ_ONCE(bpf.started) -> true
                                      __hid_bpf_hw_check_params()
                                        read report_enum  <-- stale data

That can leave the kfunc reading stale or partially initialized
report_enum entries or transport state, causing spurious -EINVAL, wrong
report sizes, or crashes in ll_driver callbacks.  Pairing
smp_store_release(&hdev->bpf.started, true) in hid_bpf_start_device()
with smp_load_acquire(&hdev->bpf.started) in hid_bpf_device_usable()
would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-wip-hid-bp=
f-fixes-v1-0-dae7bfb60e48@kernel.org?part=3D10
