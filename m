Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796165678;
	b=ra2TTUhUQT4T6XQh/HpnuBXyAB9DhBZP1chRANcHdbIfIZH9yU5lDySj5GfFAH2gUOpR
	 wb7DBV3H6WRFbtypPL+XoF4qwKyNX/EELG/Otm1EcbQZoW9FO9nNkO5yUlLD3JytUMHxW
	 pPUbT1ZFIyYvc/tTMmzJG3VzRdCa7r/caRDtBiFPKNm2k0FH3XGHX/GnLejlXa9KzsEyr
	 osgX+E2FjIu6Vw5f6rX5qrr/8tmTD8PtAzsknWMzG4vSLoukjRYZXjqN71fADitHZbne5
	 Zb2Flotbzg8Jf4FghQoSn2Sz6VqO+Tkfde8V+mbYlS687TT2syimjRhp1W8skjMnIRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition;
	bh=g1ZUHihGrhKv2ZCApjfj+b1dLXUOj0GtQ3bjRi5AKCU=;
	b=J01vre/CLCPQcq2ZgHYnjHtPF3F3Vv5yqDx40ezyYpelD0FLwEo5LYP1AJbf4mYBWPGk
	 S33uRSSVANHLwyY3lmvUVUmgnzXpWqEv29nHi7/NXKYWGkFEXhXEQJ9NvLn5VpVXTjT3K
	 QmEAysxJ0ONuXEI31EZ6DYr6gfpjzzI1qQkrNsDQHpMqUfqDqnM7TimRcYUPZWpBIE/hU
	 bVph31Ot4KPGSO4n/EdJQutlNFDnQVvno0MI0mwT1x5shuEgXdzq6r+U2LgiHjJKVIWWO
	 Ea5ArxEoeXPnJd8RnA9s8RSiywBsyK72jfmJ/MaEY/bIMYomIcCktBJnJEBLkg8R0ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJ3QH4QK;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3B380606A325
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 22:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B380606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJ3QH4QK
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-15ea896ddc8so20173913c88.0
        for <linux-input@vger.kernel.org>; Tue, 01 Dec 2026 14:54:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796165677; x=1796770477; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g1ZUHihGrhKv2ZCApjfj+b1dLXUOj0GtQ3bjRi5AKCU=;
        b=gJ3QH4QKELB0+DsXDzZaJ6C3O+RFp8qsubH5kcjxduWdQYTQccVC6Va0Xza7ltwBOf
         jzlogx2Xn9pDijK2e9ch2Uiod3OX685R6L4CD5rLYJG7vNv+Eap3eL9MoWfXkDGeSvEg
         Q7xa8d5g2dXvfTSp94Vm33Hn+VFR5QAovxJDfIASVVkF1s4W97696xWGKj0D7/ftSGUS
         bPbHsYch3SVuOkfprXFBmBUiA7U08ATcz6rmVbMqOI49qZUnpeS/zOti1ggdWs7kwSfj
         5OJGf1vLx29NtCa8TSdMlKc6mQ0T2Teu8zmSYjLZRn+BQswshFWy74x5iEraU4zUbH8E
         q3qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796165677; x=1796770477;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g1ZUHihGrhKv2ZCApjfj+b1dLXUOj0GtQ3bjRi5AKCU=;
        b=L7WrotTrScGtDgmgCrPHvXA0klXVpT4gmMQFJCR9krhIauyoGc0wUnzD2AVoMmaFUt
         HCQVONVUnNAEhfySG+D+/oyy5sM2zHwQCN+Apsoo82h84GYeQ89GZ2zbWRt//O2J2CzI
         4poNDpd3+LKkhg5k3oiX99Zy9aYOnI+P/HG356RuNMsLh10W9JbFA2WMWpHgGWEdAkE3
         0dJe5iRyyypjaf44ONMXGxzAztCVDwf7yF3pBhtNdie5ZWlKvdl2+G1onBfp3Q2fH+Sl
         jCviymwqczgJQAhsKaTcXaxZJoMKJkwiIxNi0hMT8I5TmPDfcUx2On5ZZfQaUcm7UYZE
         XSAQ==
X-Gm-Message-State: APuU4Z+7SXb3zoF2iwBwd+I6REf+lcZSSkM1553OpeaY5GI5XRyUqYn/
	CYO/Rw5vC1bjdeRs1Y7nACaGoYI0kkwAcKaIhv0jFMIXe2KHjm3tCsTf
X-Gm-Gg: AZFdTZe17Lh180lg4l3C096vnrB9RiYZ0XmsPFxfzrpqfHXt2UHaALWeIdd2e7KVs42
	700xiSXj3AL3U3Z3wp5hlcWbznIk45vk7Ms3NKRRp7tfTMSlycsMS4p5fTN+fQnuj3/0tfKCykM
	E8Q3JRounIap4lwMLqqUQwdoPpD7FeVv+W4J2o8hgFHM25+aiVTdxkTBLAOqK0deOpbTNMa3WRd
	Vsb3y1Rls8jd84Yd0fu5YMmEtlz7Es8kzjsELPsRslN/7+pDSZvkmgfnPIUEHXB2mw7Ga1Btvpa
	Mbgcb6GRchYkuIiwsxX4lhwreiQqk/deYOTmsRmCFsTEPfBi6xUBzCXMygKn+Pkl5k2TFjoGt72
	L05i5XARk2lgyqeyNDBJ0c1KBktcQAuKnT+VAd0y+6pwX0TtIvjMwGDxiwpZ2jigJHEPvQHueTp
	OAFmcwSTO1zJ51tt1uqdNOibum78kMRVnE5+BXbov5Sl1EsVdM5HDpQ+7EmaniW4zJhLyx24cbb
	idLLowCJYxiuqxD4GxDlKvisqsN7V9x8srRvlH+Bgcq4LyV9oC2vKRTTCLPKI3ELjgIbaHBufMB
	z35XnDil1v8NXRz2qTsbiQxOvX7tgqEFLCWZeZCCkkVsSdzgd1PVinZVly9un8GDvQrm
X-Received: by 2002:a05:701b:4502:10b0:1b5:3616:5968 with SMTP id a92af1059eb24-1b556898b59mr37877893c88.14.1796165677256;
        Tue, 01 Dec 2026 14:54:37 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2b2:524a:9b40:57c6])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55682d301sm90659595c88.10.2026.12.01.14.54.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:54:36 -0800 (PST)
Date: Tue, 01 Dec 2026 14:54:35 -0800
Message-ID: <4649eef33d3524e43cf5ad871653f593@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Michał Kopeć <michal@nozomi.space>
Cc: linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	jikos@kernel.org,
	bentiss@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	allencl_lin@hotmail.com,
	tylor_yang@himax.corp-partner.google.com,
	felix@kaechele.ca,
	dianders@chromium.org
Subject: Re: [PATCH v6 1/3] dt-bindings: input: Add Himax HX83102J touchscreen
In-Reply-To: <20261011181633.1778969-2-michal@nozomi.space>
References: <20261011181633.1778969-1-michal@nozomi.space> <20261011181633.1778969-2-michal@nozomi.space>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline

Hi Michał,

On Sun, Oct 11, 2026 at 08:16:31PM +0200, Michał Kopeć wrote:
> Add the binding for the touch function of the Himax HX83102J, a touch
> and display driver integrated (TDDI) controller. The touch function is
> connected over SPI and shares the analog supplies and the reset of the
> display function, so it is powered and reset together with the panel
> and has to follow it.
>
> Co-developed-by: Allen Lin <allencl_lin@hotmail.com>
> Signed-off-by: Allen Lin <allencl_lin@hotmail.com>
> Signed-off-by: Michał Kopeć <michal@nozomi.space>

There was also a patch posted earlier to support HX83102J over I2C with
Himax's custom non-HID firmware in himax_hx83112b:

https://lore.kernel.org/r/20250220130749.2019419-1-mastichi@gmail.com

That is the same silicon, just running different firmware and using a
much simpler binding like the other HX831xx parts in trivial-touch.yaml,
so taking bare "himax,hx83102j" here will cause a conflict in schema
checks.

Should we use a separate compatible for the SPI HID variant, similar to
"goodix,gt7986u-spifw" vs "goodix,gt7986u"?

https://lore.kernel.org/r/20241018020815.3098263-2-charles.goodix@gmail.com

Maybe "himax,hx83102j-spifw" or "himax,hx83102j-hid", depending on what
the DT maintainers prefer.

Thanks.

-- 
Dmitry
