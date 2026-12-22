Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968920;
	b=ur2ECx7Ydk8A+UgJawH+aJUIUod0McGAiu9feqk/AoUUvvUD+Dii0A1KsOVniX+7TNWn
	 WLcI3bTD2ArfZWc22pyhG0sG9zwTq8mv5R9Xq/M74yaI0uvMCxvRanmYOtKZmuJoJARac
	 rBeCfUemkCNHUG6AF5LnRa1l+uA/7vF2HzZtwuu+ecYUtMJcVuwqccaTq7ksYB7PjHFme
	 XtqQwcLA1yUvUAVWaFufxFwuJCnfqzN9gZypOrmrEp81YmjncWGGYocrv3Rl/bpCtl6Yw
	 MicTmmoEsLQlgshUjDVeARPK9qkttxywTAhFVhm6r3u4A8tRDKWtifuh8PejvTpoQIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968920;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nJEJ7OF/VXjmrbFsNB6HBhEM3ktKVPY4B67RGYR5du0=;
	b=DMXK3YnTAVZ8Mtd5eKAigb68VzXpL4P45P1o7LIE0zsLPtUMhsJKlTSWXeP7estBLeAA
	 PzZR+tP2Ae2/EmSINrJty3FI6HgDdXFtQUnKEAjEqT9rGGXVVaybPX+kYBdnEsMNtzDbO
	 TITx1mYDJOo1n0FrlfeUvro6pPiT9PMK3U7ZhMX78oGSRhRxC8d0WkXq7y383LFQ2Ynue
	 xKeZtNySWt+SO7NGsfVUvrthJ8D/xbfOy6raT85JbwrUPHw1fdqnJklhSnpg0epbuOFp1
	 fSPYTSrtjlaaCMRdjNHlKWaHd/U1VBpqcE/1y6ZTZJZOttnr0OztGG4TwKQDmvYS64A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iqp7JjAe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF7A606A6A0;
	Tue, 22 Dec 2026 19:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iqp7JjAe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D69A1F000D9;
	Tue, 22 Dec 2026 19:48:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968920;
	bh=nJEJ7OF/VXjmrbFsNB6HBhEM3ktKVPY4B67RGYR5du0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iqp7JjAeB6tySd0ps+f73aKNP+oRljPoElq/J5xw9F738VQXpHRE0cx9q9jsAd52j
	 PkZc0L6SplRUi4EDhK1UT6HcuZENln079jSzwoi/5hgAX299ubxm5izBOk9F4g3+Kn
	 a4Lvw3sSxqTipefEdq9NqKkCQ1JMeagPjlyDQ31vYbhw6KPMUa+BuxC443vsD0pRtK
	 8jf4qg+MUJrqg2s0O1Fwvp0hKLHke6aQoK2wW9A1uyuPQpnVmaCfhN/WW65WpCBtIw
	 dyIDG4V6VjCoraSJh84ZbkdooxLFhvv4WxJszSPLUZI6iw7vbdTXjTUHDLlj/5P4/O
	 k7mUCv9YE9ysQ==
Message-ID: <sashiko-outbox-284892@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/20] HID: bpf: test hid_bpf_unreg() and
 hid_destroy_device() in both orders
Reply-To: sashiko-reviews@lists.linux.dev
To: "Benjamin Tissoires" <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, bpf@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261222-wip-hid-bpf-fixes-v1-4-dae7bfb60e48@kernel.org>
References: <20261222-wip-hid-bpf-fixes-v1-0-dae7bfb60e48@kernel.org>
 <20261222-wip-hid-bpf-fixes-v1-4-dae7bfb60e48@kernel.org>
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
Date: Tue, 22 Dec 2026 19:48:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: bpf: flaky exact kref_read() =3D=3D 1 check in KUnit
  destroy/unreg tests
--

commit 28d9d3b2224658958743e4a8c26ced55042983fc
Author: Benjamin Tissoires <bentiss@kernel.org>

HID: bpf: test hid_bpf_unreg() and hid_destroy_device() in both orders

This commit adds two KUnit tests verifying that registering a HID-BPF
struct_ops program and then destroying the device and unregistering the
program in either order leaves only the test's own reference on the
hid_device.

> diff --git a/drivers/hid/bpf/hid_bpf_kunit.c b/drivers/hid/bpf/hid_bpf_ku=
nit.c
> index 745bbad6d2460..5d122c988b006 100644
> --- a/drivers/hid/bpf/hid_bpf_kunit.c
> +++ b/drivers/hid/bpf/hid_bpf_kunit.c
> @@ -169,6 +169,56 @@ static void hid_bpf_test_dispatch_after_destroy(stru=
ct kunit *test)

[ ... ]

> +static void hid_bpf_test_reg_destroy_unreg(struct kunit *test)
> +{
> +	struct hid_bpf_ops *ops =3D hid_bpf_test_reg_pinned(test);
> +	struct hid_device *hdev =3D ops->hdev;
> +
> +	kunit_release_action(test, hid_bpf_test_destroy_device, hdev);
> +	hid_bpf_unreg(ops, NULL);
> +
> +	KUNIT_EXPECT_EQ(test, kref_read(&hdev->dev.kobj.kref), 1);
> +}
> +
> +static void hid_bpf_test_reg_unreg_destroy(struct kunit *test)
> +{
> +	struct hid_bpf_ops *ops =3D hid_bpf_test_reg_pinned(test);
> +	struct hid_device *hdev =3D ops->hdev;
> +
> +	hid_bpf_unreg(ops, NULL);
> +	kunit_release_action(test, hid_bpf_test_destroy_device, hdev);
> +
> +	KUNIT_EXPECT_EQ(test, kref_read(&hdev->dev.kobj.kref), 1);
> +}

[Severity: Low]
Can these exact kref_read(&hdev->dev.kobj.kref) =3D=3D 1 checks flake if an=
other
thread is walking hid_bus_type?

hid_bpf_test_reg_pinned() publishes hdev->dev on the global hid_bus_type via
hid_add_device().  When hid_destroy_device() later calls device_del() ->
bus_remove_device(), the bus node is detached with non-blocking klist_del()
rather than klist_remove().

CPU0                              CPU1
                                  bus_find_device(&hid_bus_type, ...)
                                    klist_next()  (pins knode_bus)
hid_destroy_device(hdev)
  ... -> bus_remove_device()
    klist_del(&knode_bus)
hid_bpf_unreg(ops, NULL)
kref_read(&hdev->dev.kobj.kref)   <-- sees > 1, test fails
                                  klist_iter_exit()
                                    klist_devices_put() -> put_device()

If a concurrent bus walker such as hid_get_device() or __hid_register_drive=
r()
holds knode_bus or a transient get_device() reference, klist_del() returns
before klist_devices_put() drops the bus reference, causing either test to
fail spuriously.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-wip-hid-bp=
f-fixes-v1-0-dae7bfb60e48@kernel.org?part=3D4
