Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418164;
	b=jXrtgtYHJFbtcqfhujJnJwblXO4D/stmCAguF8svJHJIc8sFWMDaGkD3f329WeA8GNqV
	 er+yG4f/n48w7SU+wRY3YVIfOEymkL7FCHf+QXueNQ8g7DZ1z1TVi00YiqmKagFpKpsQf
	 JhESQEBZwr/hgaBazUSvOnLiC2CSDfrPO6Gy2q87hkJVJ2zBChzcm3kHQ5PzWXL1a8p25
	 QzI4F/yKvRzLuIJ6AM6A/XRcIy2AU12JCrcT6WB/sWuFFBZj+GDwj3vbppmU3sALw7s6D
	 Ukv9V9eVTKHlnS1J7CLokED710bg+QRG6Nd/4yQb3PeJMpJgPtjRJpMF/v/HeW84WyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sow3NX2bFiPzDSP6Sq8egKNyAJkNKfe665JWVQKEUmI=;
	b=XGi6Sc3VM3Rhpm2BGGukzz3XQGJA7oUEQSx8avd9iGF0D+w+AKbbcueFNhi9D4llI6zl
	 NjmznF2d62+680UNd8l0Lshf2ZWWhpDl7IbjTlbdBXVjcUDxYmLJA58HG3HItzKhxWcY4
	 ZKXGP27GWtyjigrrM0uiBhkDZFpjnPymy3gV76K70C9RWyAyCFjCZQaIWvjbwPHgp+6oW
	 f6LNxldbmpJH0S/5cfkvzavRPh7tS8ywEt1uBMV6FOEXRECrHKoQMiHhAmS8bVc94JzEJ
	 LLQ3vRhnf2ZkIT9KFoq3m5CnShpHIraOiPR4IVtxlOiqiEIuv95l/Ky9S9g12FkFt9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NxOFgkK+;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6F60606A334
	for <linux-input@vger.kernel.org>; Fri,  4 Dec 2026 21:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6F60606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NxOFgkK+
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1133305f8f.3
        for <linux-input@vger.kernel.org>; Fri, 04 Dec 2026 13:02:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796418162; x=1797022962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sow3NX2bFiPzDSP6Sq8egKNyAJkNKfe665JWVQKEUmI=;
        b=NxOFgkK+NEOBbUIwZLPxU8PzOxttAjsSJFay5B2Xt9YxOC6Sr1monwLEXn0yPhTMfC
         cl1CZGSotgszUjWj4qDk9SdGfRrY5CD/vOTFvFPgqvq2kdCehY4t+5Vuvwz9aFAfY+w7
         qPTGTOIWgkRMWGV6QtjePfJXzZtThOMAirR/T7F/c7uWy/Huv5J2yc8JT7yox6B5EXYu
         xI3AyRBFgifzelZnJFFZmkLiCJxC3LFz/fGjV4xRak0X9VZY6ws+UMibPCBx5p8qSyKH
         fiQHzoXo1DUNv3THfmJb2CdYofFCaD6VHo/VtmTPZ6UHHkU69jtdxy1+7Efi9NMPU+hK
         dgGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418162; x=1797022962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sow3NX2bFiPzDSP6Sq8egKNyAJkNKfe665JWVQKEUmI=;
        b=JgbYVjoXbKsc+QQ7YaU8BZyQ5syE+GQu454whbV0Sxvb8gKlm8UQ6UvzPL1b0eugJ7
         7dYac7qRT1gw3xB9IujJeVysvcJHegY2e8bjgIJJaiaIY1Yz8kJzi8EVfoAslo+fV3fn
         susg8EV4pJTo3u+5ZrSrkS05lpdCFPjolnTaxn/RxdXnTxIgvLbS9ib9sIhMv2BgX2+s
         B4jdYlinI2vrPIvhpw2wla4kbcVQaoruFvIXOTw2cnxgJqNsU6KUR6siM+G9FOEiycqx
         pmu3SCLVPJJhWUyb2Nu+lfPAsSbSKT6OtFOsJTBuc5DKPVXgZf9rgqrvZXp2XLE6R+bA
         8Kbg==
X-Forwarded-Encrypted: i=1; AL+hErFzDTN4F6xxs8znJOa1CAQ4du0rJyLQ1daOh4NHBtWFu44HTFAt3atwtWvZUyl3WkhgDIMP3YmvrToWsw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHrtbC5+uyzT9Csq36zOF/xQwWoky/IcJAYcDdhP3WyToCzfRSH
	OKy2Wjd45fMp5M+Qe9CJ3Lh5H4SktnbMk/PgX/uBpGxPRrRpWJIv3zMs
X-Gm-Gg: AZFdTZfqCGZzvu3XLllGR8luEEflIDgceEnkfp4DC0IZSRNK2uYCrGzk/C8r3jF8kGe
	2Ladm+++Ee4s6kzu2tOiok60SlVqBD7pccQTG7rAuD9uaW0Qqylkd9Q4Z4sC5jDUQ6q1R0qIJCV
	4yhR4LM5UmrNdRyrPqIZo+PB9XyLa53FUldKZqndCBUzMyAHYYsOlzkPmGJCXbMgSNbgVQfF7i2
	qAYrcu9ghnberxQN6N4ujMoLCqi3zgWphis2Dsf8jFAoY2BYnGXJOzAbCS5lGYgUjGob1iyDFMO
	R6xzsEpqIaayIbJiYZJ5xAcowM0IOzSVSe5rCpSRzslubLtjtz2F6Tch59O8GUchfM0F2kqD1O1
	mooARxYdDAiUh+NxbCBHlF6VajyhSeVS48H7TOd7Gx3/ydeGDLsUY29rmZAGTCSs1GfvPrKu8AG
	jQT5HlcUdFZXLHabP4ynWZe1s858tLS5hUCMHpEtVR7haze0QetpGQvCWvdmSKDLfBlpomz+Uu9
	fZe1iZjMBV1zIu298nMtq3GIFCf9/uY9sBIytSj0CRt/f9O55zcqE4nZpMozN7w2lDfJ5q8CxLM
	0R4tJ9P7In8RLbVbl8rO5ZGm9JtB
X-Received: by 2002:a5d:5f8a:0:b0:4a9:3fba:5eef with SMTP id ffacd0b85a97d-4d1e974df14mr6412927f8f.24.1796418161963;
        Fri, 04 Dec 2026 13:02:41 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4d168a63852sm7225027f8f.0.2026.12.04.13.02.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:02:41 -0800 (PST)
From: Michael Zaidman <michael.zaidman@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Michael Zaidman <michael.zaidman@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Raman Varabets <kernel-linux-20260610-80b7ab08@raman.v1.sg>,
	Germain Hebert <germain.hebert@ca.abb.com>,
	Christina Quast <contact@christina-quast.de>,
	Rio Liu <rio@r26.me>,
	Bruno Giacomazzi <brunoceg1@gmail.com>,
	linux-input@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 03/16] HID: ft260: add GPIO support
Date: Fri,  4 Dec 2026 23:02:31 +0200
Message-ID: <20261204210233.11284-1-michael.zaidman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAD++jL=ztsS+czHukvjWCPTK2Sw__=MZxy7YRt0FMbdUOW6YoA@mail.gmail.com>
References: <CAD++jL=ztsS+czHukvjWCPTK2Sw__=MZxy7YRt0FMbdUOW6YoA@mail.gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Linus,

On Tue, Dec 01, 2026 at 10:12:25PM +0100, Linus Walleij wrote:
> > Documentation/driver-api/pin-control.rst describes no such interface.
>
> I mean literally what I say, that you should implement it,
> as opt-in, per-driver, in the pin control core. I could help, of
> course.

Thanks. I'll look into this as part of the MFD rework after this series
is merged. Your help will be very welcome then.

> > - Patch 3 adds the gpiochip without the four files. The gpiochip uses
> >   the pin functions that the chip reports at probe.
>
> Fair enough.
>
> > - The four files move to a separate patch at the end of the series,
> >   with an entry in Documentation/ABI/testing/. No other patch
> >   depends on it.
>
> I would NACK that patch, so I recommend not sending it.

Understood. v5 will not include that patch. Patch 3 adds the gpiochip
without the four files.

> You are advising the HID maintainers to merge a custom pin
> control ABI that the pin control maintainer is opposed to?

No, that was not my intention. Sorry if my wording gave that impression.

Thanks,
Michael
