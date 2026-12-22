Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969257;
	b=jC9+yImoydzkE0PZ6GGAU1lurrtYatp2X7HsG3cBIhkzHR+Tj3mcvDjtG+0IKyWz3qHJ
	 JMxe7t1meNv3VeHld7RXVlCirzd+e9WNXjqpcAlLBhtEcsj0Rw+ApOMZV5Q6I/2GKd/BD
	 RzCCEHpzEHH2dmIXc8HhwO1Z5MwX7npjUqQpTi1k1LNCTg+bpaHOc3OFi9ayjW2h7+t5X
	 52GD09fJNm8ddeDcUW55DR2+3IYkBvxshhb81R2HjCkeyB2LV9ebtN+BzZYEL/dgUyn8b
	 dfJBF/pNcAti0o8gZroCFjKfEc8ukw96OVPAWbggYtdZdzEmHP1zM35F5r6RIdWc+Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969257;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o4PoGOE1M3iGWcszNs/89C0qveOPcX649Ixmr17d4q4=;
	b=Z4HgpdibZLb3pRDspE2/6olHAuUIHG5bDdQJsvEGPDeNeeGxmTpXUJkTptagLj5UNmUF
	 7Y2afhOfn35y8nU+cYpH/w09PrnXtvmHHgytGby6nPaW/vlRT9dgCMnAqvqSJSVl+b9Fx
	 Ro7ZhB3aX8nWoWJQ7I/kYg9XmwsnH+hI5Wc+bFQbGJeCUtmcb74z69AMuzJIBhzRXIpgw
	 a06h71HBljlnkmzouchUegzdmHxljfHEYRYYqNBa8NIsm2bgoYVVGgN79/ZdmoKvpR9io
	 XJFAfwfl4tT7Zjcisry4nYA8+LJC7jHRQ7ge4YltvKO4BKteRhPfeyNKjptw5oXRL0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahO5cbdS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17CC2606A31A;
	Tue, 22 Dec 2026 19:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahO5cbdS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 966D01F000DA;
	Tue, 22 Dec 2026 19:54:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969256;
	bh=o4PoGOE1M3iGWcszNs/89C0qveOPcX649Ixmr17d4q4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ahO5cbdSWojw6Z3LXuxUp2LT78nlinTt24ize85SW4zFIjxagV54usSLdMYtqa1Xr
	 eXJs/DidaoQnKuPGQJZYcRh17rDRe5r+++wTLATr4AUaz+rvDwzzJxCWZLcaLqpV93
	 +iSKiewRcZGjQO4sVdTaTSSUL4OsSM/HWL/iY6VHkjOG1mTbvNaJnziWvtTMBYHGZp
	 Zqj/emAc/szm0RBwP0wyOntIwJ8E5WMg/APL3bQ4O8rPuPT7fiX0qonRNQNd5/IO2C
	 nOlnL/LDrmVD/cqKOOnFMYotTEkXRwR8gh+JMuCJi/Syq2/wLXZKfVJ1atp/fXZeGe
	 pACjYMzltWl8g==
Message-ID: <sashiko-outbox-284902@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/20] HID: bpf: keep the registration reference until
 hid_bpf_unreg()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Benjamin Tissoires" <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, bpf@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261222-wip-hid-bpf-fixes-v1-12-dae7bfb60e48@kernel.org>
References: <20261222-wip-hid-bpf-fixes-v1-0-dae7bfb60e48@kernel.org>
 <20261222-wip-hid-bpf-fixes-v1-12-dae7bfb60e48@kernel.org>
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
Date: Tue, 22 Dec 2026 19:54:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] HID: bpf: AB-BA deadlock between bpf.srcu and driver_input_lock
--

commit f6864f5c32b9a7c3e78d98ae2ec58265518be2a0
Author: Benjamin Tissoires <bentiss@kernel.org>

HID: bpf: keep the registration reference until hid_bpf_unreg()

This patch keeps each HID-BPF struct_ops registration's device reference
until hid_bpf_unreg() instead of dropping it in
__hid_bpf_ops_destroy_device().  It also skips reprobing a destroyed device
when its report descriptor fixup is unregistered.

> diff --git a/drivers/hid/bpf/hid_bpf_struct_ops.c b/drivers/hid/bpf/hid_b=
pf_struct_ops.c
> index e055313ffb7cc..00a7c48f13806 100644
> --- a/drivers/hid/bpf/hid_bpf_struct_ops.c
> +++ b/drivers/hid/bpf/hid_bpf_struct_ops.c
> @@ -254,24 +254,20 @@ static void hid_bpf_unreg(void *kdata, struct bpf_l=
ink *link)
[ ... ]
>  	list_del_rcu(&ops->list);
>  	synchronize_srcu(&hdev->bpf.srcu);
>  	ops->hdev =3D NULL;
> =20
> -	reconnect =3D hdev->bpf.rdesc_ops =3D=3D ops;
> -	if (reconnect)
> +	if (hdev->bpf.rdesc_ops =3D=3D ops) {
>  		hdev->bpf.rdesc_ops =3D NULL;
> +		/* no need to reprobe a device which is going away */
> +		reconnect =3D !hdev->bpf.destroyed;
> +	}

[Severity: High]
Can commit "HID: bpf: keep the kfuncs away from a stopped device" earlier in
this series introduce an ABBA deadlock between hdev->bpf.srcu and
hdev->driver_input_lock?

CPU0                              CPU1
----                              ----
srcu_read_lock(&hdev->bpf.srcu)
                                  down(&hdev->driver_input_lock)
down_interruptible(&hdev->driver_input_lock)
                                  synchronize_srcu(&hdev->bpf.srcu)

 *** DEADLOCK ***

CPU0: dispatch_hid_bpf_raw_requests() -> e->hid_hw_request()
      -> hid_bpf_input_report()
CPU1: hid_device_remove() -> hid_hw_stop() -> hid_bpf_stop_device()

dispatch_hid_bpf_raw_requests() holds hdev->bpf.srcu across sleepable
hid_hw_request callbacks, where a BPF_PROG_TYPE_STRUCT_OPS program can call
hid_bpf_input_report() and take hdev->driver_input_lock.

Meanwhile, hid_device_remove() holds hdev->driver_input_lock across
hid_bpf_stop_device() and its uninterruptible synchronize_srcu().  During
driver unbind, disconnect, or a hid_bpf_reconnect() reprobe, this hangs
hid_device_remove() with device_lock(&hdev->dev) held, wedging hotunplug.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-wip-hid-bp=
f-fixes-v1-0-dae7bfb60e48@kernel.org?part=3D12
