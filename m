Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798740425;
	b=oGe+1Cunb8BLbuMwW9IgMEVA9Jc6+l2nCiNRXTYkaInZWPH7CNmuWgRWafGcucSzQr1o
	 mz+J4rwvsUsYRykYEeM9nc/PWl2pHkB0PmLVXON2+F5DIWBw62pnpQLFtRv+v8Ff3T+lo
	 z4WSK5DILZyzqe1lTA6OYUNFSKfc2a/ovI/0TY0uJ0zSH+ebCiBGJPw9yiXO/GLCu1CJX
	 H3fosiNXInWsqUGaKUawDAfW9rJxMtgI4edaljgtDgaVx9RH44ez91UUPSHlIWwgBxYiY
	 HhRh7DsgMJQ9sK06T0VKlWoEykn67hgHcpYt/BZ4OWbzLsgwxssGSPQtVXmfIiFV9tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798740425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=R7St6E2K984QYIioR/FY5giguKOzYFV8h2owhNy2L6Q=;
	b=0BMwuoezGlI35CQu1UZ5oBzhDmGUiNPESi4ihtIpylI4JInYYVlxnTMUZlShK8tWO1RK
	 cwc0R4euteDLt2+/3PsUcWXhsquaSWqiheI9dG1l5/nvCNk6DBq3EPEa6Kei4kqOVJJAt
	 18kTU9/7+hrqlTFQzfeKgwPNfcaNcZlN0H67s40hnRojwEmDM9i/521r021ea3MHlq+4H
	 ZkYk2+nMpGXKjMH+Gzr21I8n/WWM3PbUwrHV9krfeLuTJkFMPtA//qJqRg9Nh6RN/i+Ob
	 O6dDSuKsQAtqZUnuG2frvhTOrUflTN0kqX4z/voW/bkFS/HGW31oV7DLFdYGK6TqG+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGv5Njx4;
	arc=fail smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C92606A31F
	for <linux-input@vger.kernel.org>; Thu, 31 Dec 2026 18:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6C92606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGv5Njx4
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5690bc00e9so1383809166b.3
        for <linux-input@vger.kernel.org>; Thu, 31 Dec 2026 10:07:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798740423; cv=none;
        d=google.com; s=arc-20260327;
        b=l8H0UoS0OQhf2xiHCtvlS7D5PHKQOTlk6NqTBjNT+S0dxvovz1KzGO+gleOVDbgfPq
         lDNLhIF+k379JXVTCnRdUE9JaegYVGtPaCcBkMUMSn79Vq8Gpl/moPqP3eOTODQK7OlO
         9VULfzwmY8oRsjJNlDllWcoomllqiP422WLvDXvi0qBLMmlJOVdvsMdqcaYu8ewg09OL
         Sa48W0jYtInLN5Jj6p+BTlFw1UCIT58nvQWOV6ih06e6hmkBFkeoclEmYtj9E9C/dPV4
         /K6CJDUyQf71MrcUWQEfZIcF70y7mFstfZ3njmp5H4muxK8wTSm0TCdUA0o967tM/wze
         KpvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=R7St6E2K984QYIioR/FY5giguKOzYFV8h2owhNy2L6Q=;
        fh=BPQHTS4AHCtri3eN28oM5TzxY+z++AaMLL38UxRbquI=;
        b=Wd6b1RvtsGjAOvWQZlmY5TaWcwoyJCU/kCqIt0TkuqOG/xvmZ/WldwAqJXX0N+2H9s
         fbjj8b7XNPi3CqytGh1f35mtyaC0SY7EIqGOvJ1WNg4UJw63hfzspSpYn2bxrHvwau6a
         ZM2yxhCm18UxDJvKK9ffAnBKRN4B7rxLHXrUT6i9nYMwL2odTcA/8DVjfpp1c515WMfh
         +whI34l6USVc3qmbsqwKg5cFpeAviQ4CakSppxw38weIOQDjCoZQSKPCNGc8rixb1B4u
         etV49UkWzJAbl2zxRAzbbc4BeWDFJUALVBNUaAFrGLStAy1DobyxW5lH1j7Ukxts43mf
         382A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798740423; x=1799345223; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R7St6E2K984QYIioR/FY5giguKOzYFV8h2owhNy2L6Q=;
        b=aGv5Njx4tghpXXoPCtyaIB70Qy5msHD/SrJzGlAlBGPb6NMGFKGbEqtnphVCb/EVlr
         XcHH65a9ZThvCcEtlqwSjaLnzGQU7/66RFfZujg00zJAFAGFrQwJH5dreutlAA50/zg+
         SMsYKZ6aID4YflP62fYHGfkGMkT2heOvqvkg05TQa8iQLck4bgJk3qmfN4CosXHpx6bU
         9vmxrsI+ZBVt93OQx0i+UgBysz3LCbhmIw+cTLGQ8n3HSU1alBbIuSVtNcdUAizkJYrY
         MdK5xhkgiNVn250a6HGVCTX+ZxpM5+Gut0WX4qMR9ALZputof0HFh4CBHO/TcpjM+WVu
         qWTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798740423; x=1799345223;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=R7St6E2K984QYIioR/FY5giguKOzYFV8h2owhNy2L6Q=;
        b=CTjh0nzyASDKK3Qh/SfVCi6ThtVeBksae9Ql70EfQJbj9nta20DorlYEufjM/ZhZ0G
         xAuoqEgQlROUmRMZ7adod2ewfgPNbrWEDbETlB6utolGo9t5oK61YjkI1SnIus3/utNg
         4/1KPhUYPcGqAI/K2yvDm0Fvw0SKEvvwGcYE0Vus9X38X8PCDcTsiwj+6SJV7F5B9crb
         h6fzNfFNpzbj9oOi5RR7is4n9E2kZAUKFYZmIm+InWGQBSFQ6X/hpOLoioSqhPzmt+qP
         Nty5t9Ilh3TTvZBS8iBUldbyD3OHIxgEVQoGey4PHXPMRK8f9vGlAuV70YW7NTfRWPGX
         63Sw==
X-Gm-Message-State: AB4q+uHz0VBEqFyecShGExOh4SXUjKs5gKBzymsrSpwolxPm4TJYiYJD
	Ex04ViYeyWIdZxlT7G9BYQbbeTFZzMIcCSg8fDmtmB3H7b0FKe5HhN51oKt0dtznqcmYWkkIkEr
	3dhjoh3LvSeVIXdWJvkSnEHpzOPDeZ7DNl1yNtkI=
X-Gm-Gg: AZFdTZc7zA1KEeeKnpA+3XKrpt1kRPPkovee4ntEns91U3LqLOoEy9Iot1dLyDYaReZ
	ZHIzKE12ztqU5ig2uCbow/5ybB/e3++7TUpNiV6GkAulWAoFmgOp1t0pQDBowTHyJpBL17Oj0r6
	bawli4Zrq/99JMTdq/VB2qZ94u3jDg4mJA8XUya3PEbNg3YeMseK2NuhRVcp1x377hNCvSLQnr7
	SvoxyASFCKSSWsJoowzJNGc16QCxQg2osIsiKYH7s8DKDbn2MO/AYzlSPqyk8v5JYP/9WqAprhV
	sYDZOU69LH1P0sJ+Vl93MnZ8i/VTBg4U0Za7UrPqE8Ebndr4ZYl+FK/bei4RMI8vXIZz6KO5dbw
	e/4xnBjfBcrPcvG8gNaa7Z9VYwBokE5Q31vVGbAEC3TfoWaWPGEWjwWnJDg+K3lbbph7hH2TRKB
	4d9/0lyryZEg0ElEi45TnCRScQvXHCsCa+aQFuI81xHEePapQQ+Fy3khbvnsiLZH9QTqpn2Y0WL
	2gpmOgmb0JUPnTuYRFAQFLP997NcoJsoufFGI7J1dj0At7ykxXmDT4g71E=
X-Received: by 2002:a17:907:c8c8:b0:c56:4081:c7e7 with SMTP id
 a640c23a62f3a-c59ea7f8d3bmr1637320266b.21.1798740423105; Thu, 31 Dec 2026
 10:07:03 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231170206.3133-1-julien.barbot@gmail.com> <sashiko-outbox-294107@kernel.org>
In-Reply-To: <sashiko-outbox-294107@kernel.org>
From: Julien Barbot <julien.barbot@gmail.com>
Date: Thu, 31 Dec 2026 19:06:37 +0100
X-Gm-Features: Aa3M54o1VdKjSXerNVh9le3s5npzlN27Dgwi6wOHnzFsV2Tp6A3TdgFajQNwHR0
Message-ID: <CAMGdRhH8e9T6JyFEGYOtopsn59fmEcYtVWEaWoqeLuzmFmwONg@mail.gmail.com>
Subject: Re: [PATCH] Input: xpad - add support for SCUF Valor Wired Controller
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org, sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

> Should 0x1b1c:0x3a35 also get USB_QUIRK_RESET_RESUME so it recovers across
> suspend/resume?

Do you prefer to have it in the usb driver or in xpad ?
I would prefer in xpad. It would be a new flag for this specific
controller (or other controllers with the same problems), that adds
USB_QUIRK_RESET_RESUME, to the quirks field.

Tell me what you prefer.

Thanks,

-- 
Julien Barbot
