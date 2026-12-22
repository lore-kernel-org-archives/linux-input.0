Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969107;
	b=xnOR5X9BWRnOCUCEdin8MZEQKrV4cg9sxlKKx44k8vBtv2BbqIFoeaSqMVhCAoZsklqC
	 I04m4v7tJUVUonVbQzHArbe/7rB13kxWz7q+8NlDh16sZzKwQt0cSMwmrL/mQqk2zUkeF
	 NvrxynKqQCFrYtklSJTMKTL/2R5O6GlJ10a3Yad0rPjsOAQ8nRVmm9sMqsx4R8Qgy04LZ
	 vHlmlSt9maSmX+AsFbyWIm0pmpmN7+/Uncf/mB8fYuE/gnbrlwrTJ7OagUZbHbb5IzpyJ
	 E+FNp3WVPWnbANg7U+d54ITGEJ+titw92xW/KMiYdc2WkSh2YYVPZFVo3mjbcWHz/kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969107;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YHYsk+HVqMk0L2nep3MzNssESW1rpy1Vu9HvjsEcWkY=;
	b=QadIFmy4btQWr28K8ijRVPDi4wsmbfUajYx48bRh8vk/utfDWYnN91eRTPX00KhbIGsj
	 9p5cz4JFmlJ7sEiUun2Wz7NeW6zdKxoLXpubtSYBKP1CbgVZ5BCJefdSgHXH6DnXtPRQV
	 A3Phj7t4W6SJVDAU99OArSaaeYA4f+Sh2EBYohASHc7JkUAwHPkoZmn60RGqVgKuTAkHx
	 FWROr8hvsYJzQE81CFbd/9QeES/MWLLuTh5lmrs404ShD0Z1D04juchZcf0tBLTedSw/m
	 /wqHocGwnIXw8T/JlsABn7cYJVFGudh9Zfz5ZkTSuIwGklXqyr1y6AsMBAUvVPSIp+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5Fi448w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A48606A336;
	Tue, 22 Dec 2026 19:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5Fi448w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2F1B1F000DB;
	Tue, 22 Dec 2026 19:51:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969106;
	bh=YHYsk+HVqMk0L2nep3MzNssESW1rpy1Vu9HvjsEcWkY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S5Fi448wcWFR5OtG/esSoL4+O1ICjecFu+n5jE7SFYM5BxpMenDnIv8GYEIOKGEJM
	 aCnim1ctkh5689KduLjjepEbdQtq/iBjt0M2CfcEfkix0zcgDtobnRsf0kpzkrAGJM
	 tz7KD9xNG3Z6ZAJBPIebiJQmxeoOIEmLWHqC9ZXFj6DVLF9kG+9nfI/djBRKAnQ9T3
	 hKMzZ/BwVfIWZ0ujOAqbYiA2O1aQjt2pQprIqWiOLPDf9NzwqKFmfKOdTzofCuaSEM
	 2f1eGfcQu3b5JhTWITkaO39ITKZr61/t0gassQj4vxBbe2HmMv0Z5558hPykoxkoJ6
	 9OUUrOjMYZzZw==
Message-ID: <sashiko-outbox-284898@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/20] HID: bpf: keep hdev->bpf.srcu until the device is
 freed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Benjamin Tissoires" <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, bpf@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261222-wip-hid-bpf-fixes-v1-6-dae7bfb60e48@kernel.org>
References: <20261222-wip-hid-bpf-fixes-v1-0-dae7bfb60e48@kernel.org>
 <20261222-wip-hid-bpf-fixes-v1-6-dae7bfb60e48@kernel.org>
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
Date: Tue, 22 Dec 2026 19:51:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: bpf: unmarked concurrent write and reads of
  hdev->bpf.destroyed
--

commit 099aa1c9e107e30b083b3c2f62e3c31e8ec2d5ed
Author: Benjamin Tissoires <bentiss@kernel.org>

HID: bpf: keep hdev->bpf.srcu until the device is freed

This patch defers cleanup_srcu_struct(&hdev->bpf.srcu) from
hid_bpf_destroy_device() to hiddev_free() so any holder of a hid_device
reference can safely use its SRCU, and moves the hdev->bpf.destroyed
checks inside SRCU read-side critical sections and prog_list_lock.

Link: https://lore.kernel.org/r/DML8NIYTERIZ.1GLZ1R1VJPLUG@gmail.com

> diff --git a/drivers/hid/bpf/hid_bpf_struct_ops.c b/drivers/hid/bpf/hid_b=
pf_struct_ops.c
> index cdfbe8027bcbf..e055313ffb7cc 100644
> --- a/drivers/hid/bpf/hid_bpf_struct_ops.c
> +++ b/drivers/hid/bpf/hid_bpf_struct_ops.c

[ ... ]

> @@ -324,6 +328,14 @@ void __hid_bpf_ops_destroy_device(struct hid_device =
*hdev)
>  	int count =3D 0;
> =20
>  	mutex_lock(&hdev->bpf.prog_list_lock);
> +	/* the references below are only dropped once */
> +	if (hdev->bpf.destroyed) {
> +		mutex_unlock(&hdev->bpf.prog_list_lock);
> +		return;
> +	}
> +
> +	/* mark the device as destroyed in bpf so we don't reattach it */
> +	hdev->bpf.destroyed =3D true;
>  	list_for_each_entry(e, &hdev->bpf.prog_list, list) {
>  		e->hdev =3D NULL;
>  		count++;

[Severity: Low]
Should hdev->bpf.destroyed be written with WRITE_ONCE() here and read with
READ_ONCE() in the SRCU readers?

__hid_bpf_ops_destroy_device() updates hdev->bpf.destroyed under
hdev->bpf.prog_list_lock, while dispatch_hid_bpf_raw_requests(),
dispatch_hid_bpf_output_report(), hid_bpf_hw_request(), and
hid_bpf_hw_output_report() read it holding only hdev->bpf.srcu.  When a
device is removed concurrently with HID report or request dispatch, these
unmarked accesses cause a KCSAN data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-wip-hid-bp=
f-fixes-v1-0-dae7bfb60e48@kernel.org?part=3D6
