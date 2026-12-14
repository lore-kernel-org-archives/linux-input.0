Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275408;
	b=qN4XH2nWp1ngGiyf+KTluT4eGXyQz4MPqU/i9e+4yin/lFJmjZ+3y09UQBo4rpUC2cYU
	 UStklxlkEWDX1CMwUl4YZzh6U+Oxsi7evOuSuKezr+b3vMvO2pHjflcZlnc7CFE0yx8BT
	 WtQ9+HSRkLzyw/YWpncZygRQxISb8FwbZnRFofr+QH5Z/FR8hFTFlAQK/mHDHLlThy8eH
	 Qx0hYEznnp4ms6lX/+uv8MA+97UvfOM2PRlGe92QojpGBo7SCZpyqyIWiin9S5r5JfdMA
	 ZBYJIzX/HBd7vNQOXFTEarYjAapJw5iLAHxm6FrB15iKIqRFHFlNsgZXntXU1lEwhUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition;
	bh=tGFFGF0XpdrNZlFWRCHqw1bi46NarROsyT7cNXeRcJg=;
	b=sFysCmYvzi54rNyshaJQvH9+OxF4c4D1Fz1GuES7FS4mvUwgAGEJ1a6LTrKG/ZWMM7vc
	 sdUgGJVI52WvmZrxHZXqXwuibhiQuDFMGfgomfVHQ3hYydqCYsfaiveeHjQVqe+7K/IJv
	 GrKxgemwYHYj2LhPXYGrVevTVxz8Kg9MQ0EN7zB8As0/SLHkN/y5iUjFsnmEZoqyYmfDN
	 QesblxDQgtzRZfyGqBI8EawszTz+6Ro7hbFZ1l8DsT8VU6c/LY95bplCpm6N7EE5Pooi2
	 NqG2UiJhTpIYiOyZNcM2sgGpTJti7aOn7PM8pS2l9HMWguYO6XQiqlBElbCWQAyNVGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gZ+LMuP/";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0607B606A31D
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 19:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0607B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gZ+LMuP/
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386c336eab8so478403eec.0
        for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 11:10:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275407; x=1797880207; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tGFFGF0XpdrNZlFWRCHqw1bi46NarROsyT7cNXeRcJg=;
        b=gZ+LMuP/CvdvbGr1+4AhmkroRuM/l7BVipskNNdEqrHRe+36CrR9bkzcUG0goJtnGw
         EZEVnqPdxNoN4759SQUgch8BroQGMDHSJFfzmr32fi8+1GuFo1Wew+NQa20raygSluek
         O8dN8+Rk1xs7bP8gZicC06ctAAJSzOXaxiV7CaOq26DcQlZEGXaQgoeqkH6FaNgDVIcc
         8LiETPjPETgcka3HfMI/dchUlB8/2fv4lWgxJdfnFXIqcXiXnVQjLOBiqDiB2X0eS6gK
         /tRTgYHHDywiX3pEeofkG13J5qmcvyF6UbBwksmOzLKsGEh9T6LmOnsZ+6Hgttx6c8bn
         f4tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275407; x=1797880207;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tGFFGF0XpdrNZlFWRCHqw1bi46NarROsyT7cNXeRcJg=;
        b=DP5NZiApbEn9cFpdKnv9zcTcIHb+Brx1o2BiV/QECWsHvN/U84PXSCEjSIM28O5HaY
         6kF2oTZyppp115XS/Lony/PrOLKdXdI1tmWJ2clYCefPK6vkn2kunO8HTtx6CZu3DkD+
         FFg6VqDErlPwWN6BsUxooOZeEVlusMeE6nKVVeGouEhDLzlJBJfA3uiCiYhhZB2lPWsu
         gbCtVes3o2sCtawUxrS7PCTzoVZ2q+WwVNLjKIo8guCoNSdjcVsIVWrzUHiNordK1bM0
         VUfDC/LR+0QazQLt674gzTTeY4Hun33+aKcPlnIlOyI1zQkBME8laNciexXDrwj52ERS
         qDBQ==
X-Gm-Message-State: AB4q+uGVSiEJGkKw9Bjue1pnXufOgSA7rzdHCLxJL6ipBMgx4uzbnSPx
	yhGRFVrghO0oAILL1JgJWWnQkFzfpIpVrDhRPbUM1eDzOUEWmKeK0BJb/ndaiQ==
X-Gm-Gg: AZFdTZfXBQRi8b0YuxZzNglKpVhnywGpuFL8tFaj4u9J3boo/COUu0ae4DFbTtBmP34
	o0C09xRGpL2JFWmYeiu0//ySd4TaRlhAowRf1i1nUKcj8gr+I2+GhQpjKSZb5ipdnTKZETimdHT
	9Iu7pRq4P4fVT3tQJZ2DKjBllRBsIY/I9BGX/KUk7QGSAVdN23CvtjDbUs8Q0HoX/7eIglkd4qc
	8DQDU5ibw2TReORIfqgGB4Vq0XEPNEYl7CkjRXfzMHQwxN5OkVI9Gfxsry8CFqA6KDQIa3JLg52
	p3Dc7CbQTXJzW9cCV21wAgdNriCAGjenpHtmSDeEEnF9qYCfWoMybBMXbswyrvyEfZnVXcHloXj
	FDhOm+s8k2vdTGVtssph5+nCg04hLtjmq8DNrq4yGjbStzi3qkpZAV+Yv2b2PmX3O9/SE5O/3YV
	Fa8w69vCgC100pxjr+vJY/nWHPdBWAI2C/exErl2YHHVf5WQYhu9pZYJKl5GvXWPMsyyRoT0F0L
	Sw0SriP0moODm0GofOfi+a05BQvdGb37wPoODArbUld45vstmpfCoC8T2W1VGSMQHULYkbFyUki
	nQfKUSSD30DU6JseJ+4vJwsyA9l17hMfmAMdlDUqa9EC9Hrtdjz/p0ZfXxTCcPmOrC45Hg==
X-Received: by 2002:a05:693c:41d0:10b0:386:b076:a940 with SMTP id 5a478bee46e88-38a373720damr767555eec.26.1797275406884;
        Mon, 14 Dec 2026 11:10:06 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:e2be:b9fa:5707:e0df])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7736b59sm29114445eec.29.2026.12.14.11.10.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:10:06 -0800 (PST)
Date: Mon, 14 Dec 2026 11:10:05 -0800
Message-ID: <e1e437a68928e656f0cb1a34d174d5d2@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: xbtom <cucumber@salad.best>
Cc: linux-input@vger.kernel.org
Subject: Re: [PATCH] Input: i8042 - add quirks for MECHREVO Yilong15Pro GM5HG7A
In-Reply-To: <20261214-mechrevo-gm5hg7a-v1-1-edd2b6b1a1a2@salad.best>
References: <20261214-mechrevo-gm5hg7a-v1-1-edd2b6b1a1a2@salad.best>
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

Hi,

On Mon, Dec 14, 2026 at 05:36:03PM +0800, xbtom via B4 Relay wrote:
> From: xbtom <cucumber@salad.best>
>
> The MECHREVO Yilong15Pro Series GM5HG7A laptop (Tongfang GM5HGxx
> chassis) experiences an unresponsive internal PS/2 keyboard after
> resuming from s2idle suspend, reporting:
>
>   atkbd serio0: Failed to deactivate keyboard on isa0060/serio0
>   atkbd serio0: Failed to enable keyboard on isa0060/serio0
>
> It is not matched by the existing "GMxHGxx" entry because its BIOS
> reports "GM5HG7A" as DMI_BOARD_NAME. Testing showed that i8042.reset=1
> alone is insufficient; all four quirks (NOMUX, RESET_ALWAYS, NOLOOP,
> and NOPNP) are required to keep the keyboard working after resume.

Did you test the quirks individually or in smaller combinations, or only
i8042.reset=1 alone vs all four together? On s2idle resume i8042 does
not reset the controller, and i8042.nopnp skips ACPI/PNP handling and
can also cause i8042 to probe an unused AUX port. Could you please
narrow down the minimal set of quirks actually required on this machine?

>
> Cc: stable@vger.kernel.org
> Signed-off-by: xbtom <cucumber@salad.best>

We can not accept anonymous or pseudonymous contributions. Please follow
the Developer's Certificate of Origin rules in
Documentation/process/submitting-patches.rst and use a real name in both
From: and Signed-off-by:.

Thanks.

-- 
Dmitry
