Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074429;
	b=vXLkegeMkoRIg3m7vhFor8+lbJcaDJHIGC7AotQxSEXai3GkRq+la/+O+XsQ4KACpHtF
	 IKzPcZP9KQEF7Aw5Fq+Tuf4SgbgGdgxEdgM0PP3MZVf2LBzPfdOp2F6W37RQotc/G9uRO
	 DcpV8ulGZZZXCzfbzrbGH2dxIDZlIoiMKVruoNjQcMaEkn6p8dzZM/Xvq2Vbdd541QXOR
	 7rtY0iT1fS8ty+b9MzAPH/Rv0YCydQial98mBaEouPaDevL6cQiFnVWeDZ/qLE6dS6hJY
	 ABAveJQssuhfECX5InSIPTVuADACy+uJ/XPo67Wv5f/AH8WrMTL/sQ8StSCI634bJtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074429;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GI0d4yWX9x9PFmf68cHSg+UKpo5Ua4mpOZyTqabF244=;
	b=qToakts2u9InVtKI6Ck4Qt+D89j5tEpyW6HBqHQwJOfA/8N6RiRWaR5fL1ImITG9sK6a
	 s03rhd1msZbRM11opLmbUFM50T0RUEebcgFpdl2CGJjN7V8njrZhJuxAqEhXQHbI7bmwI
	 K1eI/nFo6pCSPUYAtbcrqCwW/H/Ltmaqy2JkjOQLWkjdATfHChkXjHlD7v2ULotgYNXJz
	 P4gurnW1kAs+9dQqsm9zshALadXZEqxvjpWXzOR9dWvg+8EJUHgt4QMBZVHur2foLU9k+
	 Fski7zwWPVOpENCAvVKS0AVsXtBvMxbac78D7FMK2Q5lQSqOxybu2qSvq9WnlFYMdCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jBxy++z/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8EC606A31A
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 01:07:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jBxy++z/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE1EE1F000D9;
	Thu, 24 Dec 2026 01:07:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798074429;
	bh=GI0d4yWX9x9PFmf68cHSg+UKpo5Ua4mpOZyTqabF244=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jBxy++z/vOiu7URmKx+aJ91gypem9E0ZYHTNxtJpUi7gjRMDAsl55fCDIu8OSZNcT
	 iKnZrC8MFferAuSTbe7ua4skQPYoUPa8RW0mrGLzdQtumiaANe5FCXqLshUp2IwWfq
	 h9SFPecd1jqpxodFcl59m+5e3/wuDel/yWNCJE3iZFp2pLiZ5nLa9y+WKFu4/yzH5/
	 daYUax4tmshM7/X1ZvuSI5yjqmbpOVLuiKNMgiekQ0KHBuuN1GGbH5c9cd2RoFVOby
	 +aL3bhOSX+63BzO24NfL4g1URvBaS2t9MSaEhsgIgzrbH1I75xE8/wPYBQN4v/J5Ps
	 eJTLumaGDhYvA==
Message-ID: <sashiko-outbox-286681@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] HID: hp: Describe the Cloud III Wireless protocol
 in a struct
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brian Mak" <brian@bmak.me>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261224005825.1716517-4-brian@bmak.me>
References: <20261224005825.1716517-1-brian@bmak.me>
 <20261224005825.1716517-4-brian@bmak.me>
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
Date: Thu, 24 Dec 2026 01:07:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] HID: hp: unsafe cast of id->driver_data to pointer in
  hp_probe()
--

commit 84b5c934bee8ad6681e8e9cd3db1f4593ebad4f6
Author: Brian Mak <brian@bmak.me>

HID: hp: Describe the Cloud III Wireless protocol in a struct

This commit moves the HyperX Cloud III Wireless protocol parameters into
a struct selected via hid_device_id.driver_data so other HyperX headsets
can reuse the driver, falling back to Cloud III Wireless when driver_data
is unset.

> diff --git a/drivers/hid/hid-hp.c b/drivers/hid/hid-hp.c
> index 1551a92bb295e..524d8b5034845 100644
> --- a/drivers/hid/hid-hp.c
> +++ b/drivers/hid/hid-hp.c

[ ... ]

> @@ -296,6 +321,10 @@ static int hp_probe(struct hid_device *hdev, const s=
truct hid_device_id *id)
>  	if (!drvdata)
>  		return -ENOMEM;
>  	drvdata->hdev =3D hdev;
> +	drvdata->info =3D (const struct hp_headset_info *)id->driver_data;
> +	/* IDs added through sysfs may carry no driver_data */
> +	if (!drvdata->info)
> +		drvdata->info =3D &cloud_iii_info;
>  	drvdata->is_connected =3D false;
>  	drvdata->is_charging =3D false;
>  	drvdata->battery_level =3D -1;

[Severity: High]
Can casting id->driver_data directly to a pointer crash the kernel when
an ID is added through sysfs new_id?

Unlike PCI, new_id_store() in drivers/hid/hid-core.c accepts an arbitrary
fourth hex argument and stores it unvalidated in dynid->id.driver_data.

Writing a non-zero value to /sys/bus/hid/drivers/hp/new_id bypasses the
!drvdata->info fallback.  hp_headset_poll_work() then dereferences the
forged pointer, causing a kernel oops (or a slab out-of-bounds write in
hp_headset_send_command() if it points to valid kernel memory).

Storing a model index in driver_data (with 0 for Cloud III Wireless) and
bounds-checking it in hp_probe() would avoid dereferencing a raw pointer
from sysfs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224005825.1716=
517-1-brian@bmak.me?part=3D3
