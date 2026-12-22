Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969278;
	b=40v5Va4VlRu5Zjr4G7ohEpFuw3MGntwSKmjK/8tJzHUX9JplMMG+wgPZkro5Nkph2/Y6
	 9whBIoNuZflxYH93LSCOWhjJ7tJ3Gs21EOqeG00OAoyAOvdR8ae/AYGxBIbCImTHlkXPA
	 b7Sv6InAOpSq0sWRIGl5xVjvZCSG2QUjana/ZyNHuL6mG52O/aiIhfbcn0FC3uznEXyW5
	 H7ij9gox+hsFDhhe9kZIc059mT0QqiIB/BInvYBb0Pb6YSAiJgZGiD8gKN3GcA979Qi1a
	 /ANbL/vjebDeYFcvo+XSYeD+Rf5/RYE1VuDlqXG0g8+vAaPGj13ujERCgS9MCGW7yCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969278;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7eqSYFXRhuK5B4SIUupeWLwNg1l5Ha9a5r2to/UUag0=;
	b=lBB3OjWSNQ3QbfhGmvg1ovsCZrrxTdaUitaD+BSfXbKfNqSV80FozpN2VmoVW9tfj9E6
	 d25FLL7jAPpRgRWIy9wiro2e2krGoZZpewzLynR8TX63KNxB6rnKp21+oZr01Ex4eXkdN
	 tS4BTXmPEyYvcqIQtw5HJaDx0653ZVtlMXAVNGZZa4yPY+qRPrlB+LcdD8Dd7kq1PziGM
	 MmEVi3YN8Iax9Jxl61Fwfj9OZ3uh2oDf7f4EPvQ4p19+Lo3J5j1L/wibSEvxAsR0JnW9P
	 oWjeJVAPiMqxpcZklhLR93g0+iP/aQVz+yXEjY5FzwUIaAJhu+5SBcYxhiG/YWpvSRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I8/b5bnv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B34606A333;
	Tue, 22 Dec 2026 19:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8/b5bnv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6C3B1F000D9;
	Tue, 22 Dec 2026 19:54:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969278;
	bh=7eqSYFXRhuK5B4SIUupeWLwNg1l5Ha9a5r2to/UUag0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I8/b5bnvEggyhuNLNQ1K49wwhlIS6WL0Bf0T5FOQuRmSXNFTH5XpQMdZuEu8Jqd26
	 8RgichaNoZq8NpLGJwCXcTVuxotCDOGl86a/Ma0HnywhRJT+Qdx3YGsgN0kJLifWMU
	 5qYeyRnqj85YGRD5z96nGgaGxu3pcpjFhI5TgMQPkX2BjB6pRUpFwU0dr/Gfan57E+
	 EV+oQzwA9BLA+/Il0MmrnDcl59Lt3+h9ZXm2ao7FIcXiUmkvEza31AV6buTNNdsAb3
	 j45gOg4jNdtTY0TmNJ8XT8w+rcgGe9RTZkCj+PGZy8YlyfxKILovAuFdfhpXbsmfp0
	 NNsSS55fd0vYg==
Message-ID: <sashiko-outbox-284903@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 20/20] HID: bpf: test the device event buffer lifetime
 in KUnit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Benjamin Tissoires" <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, bpf@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261222-wip-hid-bpf-fixes-v1-20-dae7bfb60e48@kernel.org>
References: <20261222-wip-hid-bpf-fixes-v1-0-dae7bfb60e48@kernel.org>
 <20261222-wip-hid-bpf-fixes-v1-20-dae7bfb60e48@kernel.org>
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
Date: Tue, 22 Dec 2026 19:54:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] hid: bpf: hid_bpf_test_event_data_lifetime() tests only one
  program
- [Low] hid: bpf: hid_bpf_test_event_data_reg_fails() misses unreg on
  success
--

commit da26acdeec1fbb1da266fda1a342b375533930f3
Author: Benjamin Tissoires <bentiss@kernel.org>

HID: bpf: test the device event buffer lifetime in KUnit

This commit adds KUnit tests for the lifecycle of the HID-BPF device
event buffer across binding, unbinding, program registration, and failed
registration.

> diff --git a/drivers/hid/bpf/hid_bpf_kunit.c b/drivers/hid/bpf/hid_bpf_ku=
nit.c
> index 1704adc7ecb67..0f0128fff4d27 100644
> --- a/drivers/hid/bpf/hid_bpf_kunit.c
> +++ b/drivers/hid/bpf/hid_bpf_kunit.c
> @@ -408,6 +408,111 @@ static void hid_bpf_test_kfuncs_after_unbind(struct=
 kunit *test)

[ ... ]

> +/*
> + * The device event buffer follows the reports: there while the device is
> + * bound and a hid_device_event program is attached, holding the longest
> + * report.
> + */
> +static void hid_bpf_test_event_data_lifetime(struct kunit *test)
> +{
> +	struct hid_device *hdev =3D hid_bpf_test_create_device(test);
> +	struct hid_bpf_ops *ops =3D hid_bpf_test_event_ops(test, hdev);
> +
> +	KUNIT_ASSERT_EQ(test, 0, hid_bpf_reg(ops, NULL));
> +	KUNIT_EXPECT_GE(test, hid_bpf_test_event_data_size(hdev), HID_BPF_TEST_=
REPORT_LEN);
> +
> +	device_release_driver(&hdev->dev);
> +	KUNIT_EXPECT_EQ(test, hid_bpf_test_event_data_size(hdev), 0);
> +
> +	KUNIT_EXPECT_EQ(test, 1, device_attach(&hdev->dev));
> +	KUNIT_EXPECT_GE(test, hid_bpf_test_event_data_size(hdev), HID_BPF_TEST_=
REPORT_LEN);
> +
> +	hid_bpf_unreg(ops, NULL);
> +	KUNIT_EXPECT_EQ(test, hid_bpf_test_event_data_size(hdev), 0);
> +}

[Severity: Low]
Should hid_bpf_test_event_data_lifetime() attach a second hid_device_event
program?

The commit message says the buffer is freed with the last program, but
only one hid_bpf_ops is registered here.  The check in __hid_bpf_unlink()
that retains event_data while another hid_device_event program stays on
hdev->bpf.prog_list is therefore never exercised.

[ ... ]

> +/* a refused registration leaves no buffer behind */
> +static void hid_bpf_test_event_data_reg_fails(struct kunit *test)
> +{
> +	struct hid_device *hdev =3D hid_bpf_test_create_device(test);
> +	struct hid_bpf_ops *ops =3D hid_bpf_test_event_ops(test, hdev);
> +
> +	/* only the HID-BPF part: the device stays on the bus */
> +	hid_bpf_destroy_device(hdev);
> +
> +	KUNIT_ASSERT_EQ(test, -ENODEV, hid_bpf_reg(ops, NULL));
> +	KUNIT_EXPECT_EQ(test, hid_bpf_test_event_data_size(hdev), 0);
> +}

[Severity: Low]
Can this abort without unregistering ops if hid_bpf_reg() unexpectedly
succeeds?

If a regression lets hid_bpf_reg() return 0, KUNIT_ASSERT_EQ() aborts the
test before hid_bpf_unreg() can run.  KUnit teardown then frees ops while
it is still linked on hdev->bpf.prog_list and leaks the hid_device
reference taken by hid_bpf_reg().

Saving the return value, checking it with KUNIT_EXPECT_EQ(), and calling
hid_bpf_unreg() when !err (as hid_bpf_test_reg_after_destroy() does)
would avoid that.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-wip-hid-bp=
f-fixes-v1-0-dae7bfb60e48@kernel.org?part=3D20
