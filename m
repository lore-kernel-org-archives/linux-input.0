Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797837686;
	b=KeTHDqffzzJZ0hXWNqhSnXWKYm03ujv9nkYRcikVPmWBnKjRaff/dX2qGTpI2zjInbs5
	 SkgKOzBw66JT0bPz5lUqv+Emhe6oot9PkXKBP+/Fya5XVUDSGGwz4SwOeWZEfBZ76AzZ3
	 1iYIqnDMcScxd+En9K2scMkKL43YCe+jGXIwVRwdsujPZOdzPspZE7A6baeqMbs2VE/my
	 cmB712gd9phLJCowX0YbIqeEpoPVQG9ZNlkA0aCVrrkiOTUfm8lzz4kVYxmxwK8D8GrNX
	 RxYBsOEyHvh9qhg0J5Bn9bPOa/WVuZS5iBnfOkHLN+rFKFbFUWBq0JLzUBa4wujQjjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=QbB4VJRc6PRdA2s+hZeG9YFWZMth97ddJES2gVc7KUc=;
	b=rSApMSrp4x2idWaYJxJ0D4mk7HpOE5cw53u2keGrdPg8VYz6Fq0v2DB8JRxNGe9+3dCW
	 sQXKsipoXRvIErcReml3V1lwPODxjBF+Jk7lX11um2Q3S1FspFwcpxe119vb5TywOrCcs
	 achMo7NgnepJ5dVb0px96bTpiuseTfILaJLmX4c0Nk4dRwbLc3nV/DNN5wFVXeE7kiUXQ
	 lfGflKwSdOSz48DRG2LOARC7mTYVYjsKlHlBGFwCuRHOFNbeVXQZa899MjZhArsguko4y
	 mKfPb32gsM2BjlLwrSnAmo4z1oKzxCWFd2eCu5HLp8Zwfba1KQJrEqplQO8vSBEv+Eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aq7qgCfa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAA9606A31A
	for <linux-input@vger.kernel.org>; Mon, 21 Dec 2026 07:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EAA9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aq7qgCfa
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so38157035e9.1
        for <linux-input@vger.kernel.org>; Sun, 20 Dec 2026 23:21:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797837684; cv=none;
        d=google.com; s=arc-20260327;
        b=kM8e8o8qlL2BfKaG9oG6HH1mUbiMXCXuKsfDcESlwkmPMoqM3UuCWi3WvtQWiOJu09
         r9kaYCPsVBPSepNp4fkzHrtysyiBKOsptYBC5kW9VU+g4phQPRB7M17ZoqiHQcWH+q8i
         pIdoSBz8EBj0hfQMt6VtFd6bKrD/Ua4IhNoBfIPE88nPsrnCVm5NxCZ7ouV4ZwYb1FCQ
         +1k4+3xhcKDs4l6d9KPSuhOl70iyM7MFptwWpuUIKDlni/i7ukcgIIXIrU4yt962XXCc
         TJUZCOgxl3CwwnXP1JduUq2a8POZONd1vGFU+sWfwlZLXnPnAnda61tJie+CWCOBrJmp
         2ftw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QbB4VJRc6PRdA2s+hZeG9YFWZMth97ddJES2gVc7KUc=;
        fh=NSgzkeHIZ8n5u3UQTELtvs2rL2gofNpFvXaV2CQ81vA=;
        b=T2/XUl6kvQwfnd/YfG6kLcMqtMXRZ75VkCO11Ny8/GhO5viQIcg+9artvfECbkhnyA
         4VSot7VE052TUAYgp58Jh2YhD3ribjxRbxHYkiQgUbpKEuMosTvqNyjjOe/uu0CdQDiG
         hYu2V35sQrBP8K0VKyWgupdwlcPPlsR1a3Vhy8kEsWs7EucVXs4e184GyZUQlqkUz3nI
         I+LnEXoZv2k6u07BBTUwmU72IYvIcrN6RVuzCbTQn+xI2x7LPZLDu2sS/aL+HSgDYsP5
         M7Sqob/2OfLeFVIpjVXTvA8TaE4SLWmZe3etxnzi14v4vmC+sA5GOeHJfBVEAnXFrMKT
         oZqw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797837684; x=1798442484; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QbB4VJRc6PRdA2s+hZeG9YFWZMth97ddJES2gVc7KUc=;
        b=Aq7qgCfa+IVEsmARhOrg4GKCSA3QiZzlKYit1p7cUFJfGiUz5PaAVYQIZsSyL3l8Z+
         STCNym0uA8mCAbiPCvbRusV6ssN4peBaMcsC1YKMiuDNono4GipX6ZzB9yEoW7C8IFND
         WHoXtyySjdT6K1mopgPw1E+SJpkwwJjfhDhd2y8ob6KfZAPYV4f1Acg0ktBZeb7IKmqA
         qqTtcjWRF1iRpW1TtVPyW5HTE1APKh4ExiTbCjFl/LrJHHbrmvvFqH625K7EpLjeUPZ0
         KPOJyZ0uNhnWKSKIFIWTiocNbT+3F2DFFCQxPraVi0pTmFxgsJ1X7OUZi37UW3Reqib0
         bYiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797837684; x=1798442484;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QbB4VJRc6PRdA2s+hZeG9YFWZMth97ddJES2gVc7KUc=;
        b=n1jgHBVn8g5+cH5KkyWtEvboDMN48NcZmoQ2kAQR+LAN/qPMz8FS6EF79nW/h9hm/W
         3EWivJKcL9B4Rxw1tr+o7V98qqNBKX0H+DBN/XCUTPQUEzvM1GlCchq5AQJ73GMC6Xwa
         82JOiyyEN3AfvsyJKeyNFI3ukv6/QuMV9BoxoFPH6GFTSCXQEKxCJ9ovYcQkYMu3Qn8T
         JxDcqRlkGruMXVwUaZANLW8Gctg70EcwKaOOEs9MYhrriKLWt7r6Rs07BjwZCF4kdLVu
         wC4Mmoj+KYrKhgjEJ2ZawgKAPTQfgd8+Ul1FRR/e+tpML+Y0I3+pUvU3kkWu3eXAkQn0
         CW4Q==
X-Gm-Message-State: AB4q+uExdzEgfpn52hmbDAbQpjH3EzH5PJuuY+b2ePAjrsh2gnc51xqu
	fobJtk0x4fFZNu+TliZX5lcTzDLjv4Q5hNYgdX8gH5div4Z0i4g24aP5Z8LKqDRdC880h7cta8n
	OISWyXZ14cDLk3O1ti5ZHPC7ODyRaQz3EZZau7aI=
X-Gm-Gg: AZFdTZdBlIaQeGtlX9XEbN/3b8R45IX6JUI7yZQ4ljejPZjdVKkLj/cz7WEYbh8jyb1
	+tIQ3yS7PpH4aLtQ7INd1juQ8N8asjGUmtlWJj6Y+oWzVAJiWwZZOyFw20qmWBdo2FIcHTtaISc
	DGh0qJmQYx3rdu7RmeyrkbGy/fRxHimieeU2IVFDc6lu00RSKq7gVzifu+yv6CsSFf1NnqwJzT1
	N8Uae2dDO68vsS3iQqt9TaTUqUtIedKUTWfenj4rqiOaOcQaFQqaNxPZgKu1+4ZYzJ23s219AAQ
	eOxDsVSwF5scQCBaDT9NDWsMT75eo+xrQEMtm2Ay5x3j3xWOvox+XmjCT0pl9UpOR9PVbr8kOis
	Uhx1erFNjymme/9llrLrizewmJOL0bfd2vSfFRpecjBPPZhPjbZZy4qw3b0vX
X-Received: by 2002:a05:600c:3b9c:b0:4bd:b9c9:52f with SMTP id
 5b1f17b1804b1-4bdb9c908d1mr51906735e9.31.1797837684305; Sun, 20 Dec 2026
 23:21:24 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220-hideep-key-index-v1-1-d8ffed26162b@gmail.com> <ayi-Z4l6Vnn8rOCv@google.com>
In-Reply-To: <ayi-Z4l6Vnn8rOCv@google.com>
From: Maoyi Xie <maoyixie.tju@gmail.com>
Date: Mon, 21 Dec 2026 15:21:12 +0800
X-Gm-Features: Aa3M54rPvrr0ea8XxGcOhMNDX3pvmj215D77MA8GqCmD-jMV8vheVWPGmU-2VjA
Message-ID: <CAHPEe=G58Of4V516CwYiXFwZ0A-4fXKQogpSMy0B9aJi6UO_5g@mail.gmail.com>
Subject: Re: [PATCH] Input: hideep - check the reported key index
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Dmitry,

On Mon, 21 Dec 2026, Dmitry Torokhov wrote:
> >       key_count = min(key_count, HIDEEP_KEY_MAX);
>
> Why not clamp it here to ts->key_num? Or reject?

key_count does not bound the index. The index comes from each key
event (keys[i * 2] & HIDEEP_KEY_IDX_MASK), so a report with one key
event can still carry an index of 3 to 15.

The patch skips such an event. I can send a v2 that rejects the whole
report instead, if you prefer.

Thanks,
Maoyi
