Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798870385;
	b=x4MTrLsxsNj9cNEpyJVsKWHBNvu79HiQPQ/n6+/Z7NEVrCUhJWI6MywzuQqEMYf6T+CE
	 ilO/1VBFBicxT1ZB+VoHYUIgrOXAKdkClZrPJk03R9mf1xNTfibozw+uj49LflMU2/i3N
	 NbE88RT35iEVScGEinejVSVVj5rW1DPTv49f94clZ7Tq3v7KNFeh5tmgIVGYEquBnbYJK
	 FmomFR1gdi+NYOxdk1W2dgTX1DTQzwFu0kRHJ93oxsLaj5QCSA2ZPcdd2GxoKlVRDWSDO
	 dUm62hkk3FqG2zNo9SurCaq/17Ui9Jwk84jOUsLYlq9FqvjJ3y1s9nrhDk2pnWUHySw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798870385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition;
	bh=Sbyr4C/GMy53OnbrbQ19R9D0G6HUAmOvriJR1AsGCD0=;
	b=0HqRSZXS3mqx6wU812WJBzNOawoxYDk8kfm9dpFdEniBsvTeOJBW6Gy/oytbZWao909t
	 6gmG5S8FwztrJ81af3D+S1kxZlnzW0/CKhKaDJTXhVIm+9KwQUxnURiusbl2e2Lvf0VmC
	 oMbWLq3r/dYeTgtVSJ5ixg1qrLMeFDMslHIE5oLcG/4NnKnn5Y519n5M1S9A179l82TE8
	 9jnFVjwyaLiA6ethYhDTXpqAYvHTgbU8NVAWExfRiabwGIYqqIAPN4OZcKlICA4HXx1dm
	 5OGkbQ7eQ4AOpI20lMpd5oTJxPou1p8AxTYuJSuVuvhu8DNDX2dZe181/JkXSF8XD7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WTpCORC9;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A44ED606A31F
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 06:13:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A44ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WTpCORC9
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso589690eec.0
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 22:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798870384; x=1799475184; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sbyr4C/GMy53OnbrbQ19R9D0G6HUAmOvriJR1AsGCD0=;
        b=WTpCORC98WuwnlwCYLvgTjwfeaUXqatgkEJuhMB2NjcIc2hAibr1hljXKRpe5CzvHr
         4x8pMdDnzuQlTIFe5cEylnZggfnJbk3Hqcl2Sj42L5GUtdT6JntCSrQc96ene7KV+gY4
         XaD1zypuJ6oBbrXI78lOJ9r+ITlD0u9YRjKZ3vOS40BS6enApfPnFt9wUy1Oy6S8a/Af
         9jL7c+8/DRsJVn4UxPdhKWkGly/vtmlIuwMhuZDCsIpZqXxusPOSL41FR+qezBx5hQoN
         rSDvLKUYl/31I3I2r2AJan70oieh6fXIJ57c83vXPlsiuI0kJkgX87+cz1O+Ctn4r9zI
         84xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798870384; x=1799475184;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Sbyr4C/GMy53OnbrbQ19R9D0G6HUAmOvriJR1AsGCD0=;
        b=eXuaE59YfvSyUNG1CrkVQgkulRF3Mrvd8zGEiRJ4ZpbyOf3NXGAdwvM5igLMgDnzqV
         tx00QLf1uCi9C51S53HExbaNM7D/mW9bG0ux7VoGEIEwPKYmPOOh6fG7csTXUQlTVWNp
         4uXq6awZQUb3LSl/AFoE4khm89jv0Y/uo1kMr/2i48IalICtpbJY/Z6XpsQ+7OawFlUJ
         rvDaDaHIIijWRRAmKb1MRvokBkWHgZeUm+eR8ft33B4iD07t9EqM9aOhMJMhNcVWy+zO
         A6XLr24e0az1Nqw9J4YzrzubZ2N25GXH1AB4ra81o5iyO3bKoAXg7wKhd4s/SiHhpMuY
         JG2g==
X-Gm-Message-State: AB4q+uFq8Rz2mDkHxdzsEUdcPz/VeuUDvrCxiQG4IsyYc4Om0SNzqQK0
	EkP0z/U450QUzkrAMtkOayz0qor0bs5K/fpdGHbyl3uUwkqpQn24KoZ9
X-Gm-Gg: AZFdTZfPMTGYedF0yf0iTJCH6ST+zOp753YwKlINGaGqthDeoAEcgryQFVtx9m3cIB6
	xGUXapE46FhwJzDVZPXlUjJbB9dnE19dnW+Ge5JDp/s1cvaoB2Qb+DNM+HQ7S4zoXbJmZzoHUXR
	THB+FVdARw0ENtkVz9yMWv04/EZ57+/Ktxcp8O6lQC2x0+UDFIYLA1mEeAf/SbnL+A4rcrQKpoR
	rjQkPtYTybBSUk8d9+W4AmEku3+UbTdzsEZZQOdEM7As02ofbbfjZAgM6lW5/bkICMDBK5l9Fts
	I2j/IaH70QRlhgBwQdnucxaAHzV5xBx1n23Qxj565WtCvErfKs4kg8urykeXUhLTm4rUUIkx9xu
	3I1EJqdYW1rZKaejm1RTNfYNJEOW8r4qRCZFkvIHPHInFrOIvpU9OUcDGBeJiIWRbFAIyMwtv5x
	+vTD4TTbbcLqPRUiZeiCML3NMrN544jebmDp3UaRsmxhNQMeZmx63qCToDSwkOWYEJoQFXvALvV
	6XKJ1kBoA10/L+0DGJg72ZgsEBXWcgFhNBRjO8IehdLAjQQexVoh88GfHmnkPsoBNZJmxmBIJ0o
	yifgIj3qSvac8okwuGnTnSNbaeaJ6H3gWkCiAfVJHRlZefRgiLqbTG2ssVvMsrO2TRwxAxOnhUr
	l+YSWEOhsLlU0SkI=
X-Received: by 2002:a05:7301:1484:b0:389:e910:b742 with SMTP id 5a478bee46e88-38b27960634mr53266101eec.32.1798870383616;
        Fri, 01 Jan 2027 22:13:03 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:f140:d6db:d93e:6d3c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm74062756eec.21.2027.01.01.22.13.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:13:03 -0800 (PST)
Date: Fri, 01 Jan 2027 22:13:02 -0800
Message-ID: <517be045f5ac4012a1d9a6ca80362461@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: linux-input@vger.kernel.org
Subject: Re: [PATCH] Input: tps65219-pwrbutton: fail probe on config errors
In-Reply-To: <20270101074557.436-1-liu1298662399@gmail.com>
References: <20270101074557.436-1-liu1298662399@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Jiawen,

On Fri, Jan 01, 2027 at 11:45:57AM +0400, Jiawen Liu wrote:
> The power button probe ignores errors while configuring the PB pin and
> unmasking its interrupt. An I2C read or write failure can leave a bound
> input device with incomplete button setup.
>
> Configure the pin before unmasking the interrupt, and propagate errors
> from both register updates. On either failure, make a best-effort attempt
> to mask the interrupt: its NVM default may be unmasked, and an I2C write
> can have taken effect even when it returns an error. The new failure
> paths run after wakeup is enabled, so use the managed wakeup helper to
> release it on probe failure and driver removal.
>
> Register the managed input device before requesting the IRQs. Input
> registration adds a devres unregister action; requesting the IRQs after
> it makes devres free the IRQs before unregistering the input device on
> probe failure and driver removal.

Managed input device teardown is already a 2-step process: unregistering
disconnects handlers while keeping the input_dev allocated until the
IRQs are freed. Registering the input device before requesting IRQs is
not needed and only exposes an unconfigured device to userspace.

> AI helped review and draft the changes. QEMU/KUnit used controlled I2C,
> real input registration, and substituted IRQ actions. No TPS65219
> hardware was tested.
>
> Fixes: c8cf6e2328ce ("Input: Add tps65219 interrupt driven powerbutton")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>

Overall, I do not think this change is worth taking. There have been no
reports of I2C glitches during probe on TPS65219, and not having the
power button device registered vs having one that does not report
presses is not much of a practical difference if communication with the
system PMIC is failing. I'd rather leave the driver alone instead of
taking untested churn here.

Thanks.

-- 
Dmitry
