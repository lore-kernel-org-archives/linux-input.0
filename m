Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969076;
	b=hJRe3q6we42gwbEU80c9uczgVNVVzlYkzL1I6rmLa2uu6yx6FxLeFwBrB5jKACtz4Isf
	 9N9EYrfUiwtXoOJl9yWqz9gyI3Q0iZK/hQNiFL5ssBYzHG/1i/eVo5BMwdR1EJOie7SYd
	 I0RPHpEU0whAdgVJpCb8VBAJLplUurvHTkRW/FVweYGVTdKRzmYorFRMPm87BlrnJyrJ/
	 SUEizQMx6QocC/MCDOgnj87RNwkf9swelvuRPGZbSoNLFszY+CP1FC4DGGmqPyBGg13Gq
	 1GALfHBkKBFDjPBbrnJ2m/Ceon7K62K/UHsk/IuNB2cQ2G+dNHoRkoS1L2f/SePRLnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969076;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dOzBKbzc0NP5r7hZVY7XOVI0RR8EGKitU9TBZcfVXzE=;
	b=ruKO06TKhI4PNmhXXwyxDQL2+Uh6w96ULDEmKcG7s7+8Wd8yXVPURaTIw+ryNDhEfJ+Y
	 5OzHiVg0gJAAUXWMIXXz+NdbHTLIgho8rmCOdv4LhJcsVINx/BLl833T1EMh8zrFlHXQh
	 3WfhRMrnptWuUjVULci3WMEcfvC4OSCpfQErnM4JP+k00qXs7cCPPiA8xL11XW1T/L0to
	 JfuVWHcnG/e8k+kC9mlhqkDneW3VZLltGR+kHykpMd+AWZHZQuTHXg1BlioKA4yUbaFey
	 5rq/0xATqQLCvipQPNqWd5pgkP3Wj92k5wLUnszjCc/3WubFtA4LMDymc61zXXICDrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJjFmorr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D2B606A31A;
	Tue, 22 Dec 2026 19:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJjFmorr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C02A1F000D9;
	Tue, 22 Dec 2026 19:51:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969076;
	bh=dOzBKbzc0NP5r7hZVY7XOVI0RR8EGKitU9TBZcfVXzE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OJjFmorrHQ7TT3COOQxoCaTLDirYPHucKTmVJ+TS/7t9uwgL1pPLgj/eBC1bifIUl
	 /3L1hliUTns/+rryNLCLZdPCxqJdbnwYU8Di20j4nYlvGFqtxz6oc9IShbqLI0azJe
	 Ry7g8etxl81SDD30chujP2niOKXWxBCBkR+8sRVoulo4piPOWAIb552Ac2PLjankX/
	 jQcmbstrDJ+gG+Qz4YkT1/oBhMdfglBdwpdktzNMApXexzu8mMSlViz/ixovwMvxeg
	 XnLCPeyImlaBUCNSW6XQ1/taXhVLPGf6V6i9U6bvLUy4ASwfewsaI5cb6BuPLyhZAw
	 KJYqWF6I09xpg==
Message-ID: <sashiko-outbox-284897@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/20] HID: bpf: walk prog_list under hdev->bpf.srcu in
 device events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Benjamin Tissoires" <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, bpf@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261222-wip-hid-bpf-fixes-v1-7-dae7bfb60e48@kernel.org>
References: <20261222-wip-hid-bpf-fixes-v1-0-dae7bfb60e48@kernel.org>
 <20261222-wip-hid-bpf-fixes-v1-7-dae7bfb60e48@kernel.org>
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
Date: Tue, 22 Dec 2026 19:51:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: bpf: unconditional Tree SRCU lock on
  dispatch_hid_bpf_device_event()
--

commit f581d63cd38508cfec5d8473dc63edb5a2b831b9
Author: Benjamin Tissoires <bentiss@kernel.org>

HID: bpf: walk prog_list under hdev->bpf.srcu in device events

This commit switches dispatch_hid_bpf_device_event() and
hid_bpf_connect_device() from plain RCU to hdev->bpf.srcu and moves the
hdev->bpf.destroyed check inside the SRCU read-side critical section.

> diff --git a/drivers/hid/bpf/hid_bpf_dispatch.c b/drivers/hid/bpf/hid_bpf=
_dispatch.c
> index 001cdc807600c..3f1c574c1fcd0 100644
> --- a/drivers/hid/bpf/hid_bpf_dispatch.c
> +++ b/drivers/hid/bpf/hid_bpf_dispatch.c
> @@ -35,12 +35,14 @@ dispatch_hid_bpf_device_event(struct hid_device *hdev=
, enum hid_report_type type
>  	u32 allocated_data;
>  	int ret;
> =20
> -	if (unlikely(hdev->bpf.destroyed))
> -		return ERR_PTR(-ENODEV);
> -
>  	if (type >=3D HID_REPORT_TYPES)
>  		return ERR_PTR(-EINVAL);
> =20
> +	/* hid_bpf_unreg() and hid_bpf_destroy_device() wait for us */
> +	guard(srcu)(&hdev->bpf.srcu);
> +	if (unlikely(hdev->bpf.destroyed))
> +		return ERR_PTR(-ENODEV);
> +
>  	/*
>  	 * No program has been attached yet. Pairs with smp_store_release()
>  	 * in __hid_bpf_allocate_data().

[Severity: Low]
Does taking guard(srcu)(&hdev->bpf.srcu) before the hdev->bpf.device_data
check add unnecessary overhead to every HID input report when no HID-BPF
program is attached?

__hid_input_report() calls dispatch_hid_bpf_device_event() on every incoming
report with CONFIG_HID_BPF enabled.  Since hdev->bpf.srcu uses normal Tree
SRCU, guard(srcu) adds two out-of-line calls and two full smp_mb() barriers
even when device_data is NULL and the function returns immediately.

Checking destroyed and device_data before entering SRCU, or switching
hdev->bpf.srcu to init_srcu_struct_fast() with srcu_read_lock_fast(),
would keep full memory barriers off the no-BPF fast path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-wip-hid-bp=
f-fixes-v1-0-dae7bfb60e48@kernel.org?part=3D7
