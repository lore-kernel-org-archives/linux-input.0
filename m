Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988330;
	b=eMo9/i06V5TbbbE9GBZQqbOhpJSUJbpEyyHMKOaV7Tq14Dx9LlOFpqQ40UcGh1aJvG9H
	 +AGWx/dccf7bdy3nj+vRdWedo0AHLCbwB/vylNjmsLM3T1xnDJ6R3mtgLfyN56PkIDm3k
	 c4rJmZLMV4/MK4lIPwT98DFBhLP1rozvy4y2bSGZQWmmJoiQjpAYbRrjVlIY1J9kk1G/u
	 2hBfAM76KICfc4pF4joyMcg8ovXvAxt/wjYN8sv0XiTr5kFmDJmrvj1EikzCL5f7TpxKG
	 8ub/T9IJcJXYXBqcSptIbIqQYypmGWou37GGA8ZXks/KMTKb3XhFtUzMfSadaTQy2qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988330;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=0vQLfLoULdZAupcwjcbcVU2dMd6t6dgQJYRDipZ5bXw=;
	b=khfWR3/MmjjUpfiqbNR6PaFMi9Zr1wn25TVcjUg+9LPPoxf++U1HwgfStWb0OFaeF3S1
	 yNz4L5GiI0WAEPuLUfBOzPk/ciBnF3LQbAj2c3hScEyoYHvbA53Bwh14DCW6Gxe9+4o9D
	 sw352sWfHa1tgYM89s5LIfHxx2zzOBZ0ihWVxnvauuTPVMFbCwUlen2SzcOtY1Gz6pLD9
	 5H7Gjuj23ehNQOftZhxWFfzgcwAJM1Ibb5EHpenadoQfR32pZbqSMzfddEIKdGioXqXP5
	 H6ainQk5XWT9AqP9yYHTFZgc1uMQqK1oQFIv5uen4a5K2cvn5sRfSIQuVFyLHrCbxzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BtZy/1Xd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10747606A31A;
	Wed, 23 Dec 2026 01:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BtZy/1Xd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFA551F000DA;
	Wed, 23 Dec 2026 01:12:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797988329;
	bh=0vQLfLoULdZAupcwjcbcVU2dMd6t6dgQJYRDipZ5bXw=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=BtZy/1Xd8ChEkai0ROAh1NBn2fwdomdlbpP3dkMimxEsNKASoD+OyflQT/3KqJQqu
	 JRxmgHr7GxlI/0DUFzTob1QnP20dFdW0CeX70SfTKzKuM5j7gx8gZTzFuq4bfqIJsq
	 hkKJl0vUs3oxw9MGZRv5epQEPidxJJv16ZpfjRV0zIQ24WBaE6TfUtWxBSYJO171Ts
	 HDa3/78nJSinZwxjpErddRo70O+xcgnmGCONDPK723IrrIUzSJAU3/KwMEmma82+5h
	 hGyzEeXnns+lmgyDx66ErnD07P2Sr6ESRdY7KWoVjhek/pWLX7dce3UKnRV8RFTYzG
	 //UBsdUXQAWGA==
Content-Type: multipart/mixed; boundary="===============0886526809553993278=="
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <b09b59b038c089b829fe2629ff6a581020bac521364b56feb73fcacb5edbc238@mail.kernel.org>
In-Reply-To: <20261222-wip-hid-bpf-fixes-v1-6-dae7bfb60e48@kernel.org>
References: <20261222-wip-hid-bpf-fixes-v1-6-dae7bfb60e48@kernel.org>
Subject: Re: [PATCH 06/20] HID: bpf: keep hdev->bpf.srcu until the device is freed
From: bot+bpf-ci@kernel.org
To: bentiss@kernel.org,jikos@kernel.org,ast@kernel.org,shuah@kernel.org
Cc: yfzhang23@stu.pku.edu.cn,rhkrqnwk98@gmail.com,xmei5@asu.edu,yassine.ouamer@proton.me,linux-kernel@vger.kernel.org,linux-input@vger.kernel.org,bpf@vger.kernel.org,linux-kselftest@vger.kernel.org,bentiss@kernel.org,ast@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed, 23 Dec 2026 01:12:07 +0000 (UTC)

--===============0886526809553993278==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> HID: bpf: keep hdev->bpf.srcu until the device is freed

TL;DR: Commit message only: it doesn't explain why the kfuncs now hold the
SRCU lock across transport I/O (so synchronize_srcu() may wait up to 5 s), or
mention hid_bpf_reg() returning -ENODEV.

> HID: bpf: keep hdev->bpf.srcu until the device is freed
>
> hid_bpf_destroy_device() cleans up hdev->bpf.srcu, but the hid_device
> outlives it: a struct_ops registration may have found the device just
> before, and a sleepable program may hold a HID-BPF context on it. The
> "destroyed" flag checked before taking the SRCU read lock only narrows
> the window: a dispatcher can still lock a cleaned up SRCU.
> Holding a reference on the device must be enough to use its SRCU.

This isn't a bug, but could the changelog also say why the two kfuncs now
keep hdev->bpf.srcu held across the transport call, so that
hid_bpf_destroy_device() waits for them?

The in-code comment gives a transport lifetime reason:

> diff --git a/drivers/hid/bpf/hid_bpf_dispatch.c b/drivers/hid/bpf/hid_bpf_dispatch.c
> --- a/drivers/hid/bpf/hid_bpf_dispatch.c
> +++ b/drivers/hid/bpf/hid_bpf_dispatch.c

[ ... ]

> @@ -434,6 +438,11 @@ hid_bpf_hw_request(struct hid_bpf_ctx *ctx, __u8 *buf, size_t buf__sz,
>  	if (ctx_kern->from_bpf)
>  		return -EDEADLOCK;
>
> +	/* hid_bpf_destroy_device() waits for us before the transport goes away */
> +	guard(srcu)(&ctx->hid->bpf.srcu);
> +	if (ctx->hid->bpf.destroyed)
> +		return -ENODEV;
> +

while the changelog only describes the SRCU lifetime.  As a result,
synchronize_srcu() in hid_bpf_destroy_device(), hid_bpf_reg() and
hid_bpf_unreg() now waits for in-flight kfunc I/O, which for uhid or hidp
can last up to their 5 s report timeouts.

[ ... ]

> diff --git a/drivers/hid/bpf/hid_bpf_struct_ops.c b/drivers/hid/bpf/hid_bpf_struct_ops.c

[ ... ]

> @@ -197,10 +197,13 @@ static int hid_bpf_reg(void *kdata, struct bpf_link *link)
>  	mutex_lock(&hdev->bpf.prog_list_lock);
>
> +	if (hdev->bpf.destroyed) {
> +		err = -ENODEV;
> +		goto out_unlock;
> +	}
> +

Similarly, the changelog doesn't mention that hid_bpf_reg() now returns
-ENODEV for a device already marked destroyed.  Could that be mentioned
as well?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/51210592659
--===============0886526809553993278==--
