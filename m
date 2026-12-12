Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797040839;
	b=439NAU8GMye8sWeEtOgCuiA0S6kVTO0aR8iOQqHNmWOmZ8w8VVT0Yk4QTb8QdMCDcLJ3
	 OaLmg4KuI6wBatekWOxwGa4fN6IQ+TBs4Ar2XoxsItoyXU69kJqnF1kA3YoaI1p62UV4y
	 jgqj2GSYqNtGUzr6zT3JgQC/+gOGQZeImPyodXQWNahFlbVhHUVDLAl6mszW/6sGWCvr1
	 ZA1DcSwoqX3h4QkLUZiNhYbr52L+xv+74cuBlneIQGUc0LXFSnMB9vZZbROYiIU+LMXLL
	 7iCdn2Sz4T+pZco7ILMyk91WE+knEkP0TyQNquPJCz86INAY9i5GFapmRtD7rsaE8SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797040839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pQnnlHFMQ5tdTPZKhTPIT3mFZFJZ62VTWCdTxLhlHXM=;
	b=RrenfWarG+0zR6cjpd9FQCnWvnulKVUwTL0w/UYuBY00KRDMqFAdNJUYc8MqaAhxbH9n
	 YI1MMY+SP9ZIKWbDZsvtMGNTRspZO0xQC/Y6Uk/dZUE1qRUmTtbNEAxdY0n7BjaNuN671
	 hefhoLJRNIqSbCbVgxTEp1UOq1W9nf+0FgsVc9M5F/+vsoiQCiY8gKclJUn/TsPFXirg+
	 4ELfErRBs2msx3BeWSXZ3/46Fo6iNIuarvzux5IAM+xa1A/LLLiYVvoZdZNi1/K+EPCfm
	 lVTgtjKCawyYquKQzNua1sPveMJRRWS/+mZcoKXOR+Vt4qX/F8YP4AxFEqiOfryKb6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WGSdmWwp;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F064606A31A
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 02:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F064606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WGSdmWwp
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f09190e85fso2813935ad.3
        for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 18:00:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797040839; x=1797645639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pQnnlHFMQ5tdTPZKhTPIT3mFZFJZ62VTWCdTxLhlHXM=;
        b=WGSdmWwpMx9m6KmWH3nmtkalvQVA13qudopdJdSSPu0mFC69cNpbQndc7c1ffUQQRA
         Gkuz4d6OiuWsQvkCaFfucA+c1A0JlhdnKHENbf+KT/rB9Z8wHUyo9i8yDBgCD9N1SA4/
         v6wqdSm+ADgYJns3KkBcBtGPZGNvHE/MQjv6khUeryPguwJ++L/bwP1Hnu+2HXBtjwFo
         eRHD/bJaoptpcgMWfRHw4ajOJSpmhHCHAw4UJX54SNi4Da6eKtvDPcfKRX7PBfOlAKDC
         LrIwRYKC5SsT+VLxh6qB/2AWkktnlBzdSyXO/Tkuv2ws1veI9qu0o0/UIW1llfxq7A+v
         uWBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797040839; x=1797645639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pQnnlHFMQ5tdTPZKhTPIT3mFZFJZ62VTWCdTxLhlHXM=;
        b=oBJdPZJiry4oYaNiGR4oHsf8teWC2BCw0hcaM7rssbMhJgszN4ggiyYIJMUn8ydRGG
         mCyLKKc5pgN3Y5vW1Y0c74TwlsoGFjQb5138X1crNdUVVFrgyOumG5yoHElwEP0WXQiQ
         0ZvFCGxAfueHW7vbJUZTv1LA/kcs/wljvUkmog1e+gCu8q0ix4Vgjxbxt9xlpJg6UkFo
         76CW9IYY5Qqo2o09ZyzHvpQ3BzdtoHzqpj2zt/ap4hkoWrTzRpmmx2z/+gGttTsKEuQX
         M1Q4yfclLWAiGaLwAYXr5FA6SPz94ATbpDFuVYcz0SRKmHk1xQaY0B7r7tzjqrPYXk4v
         iJhA==
X-Forwarded-Encrypted: i=1; AL+hErFh41HAIWUfhbjqH+EM38qMNEzwftcIi9mCb1A9FU8urZbfa7CGQbGdG+EjXAKrMAVJRJXK4rrYxMXaZA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHRkbJKxu7rzKu19/oaSkcxe4OFE05KiW6Yf34jJQj5dx7ZEvgU
	U/haGykanbdtDE+LWeEDeBUu08cKkqwuvIcN3g2VlcyXDKQshT+ryI2r
X-Gm-Gg: AZFdTZcTM58kbuXs+Rz5bkpSpmKJVEyfqjeqI+vyTrVw3J5A2IkR71llgDUnO+Q/qa9
	cxYE5QRxdBKeFBKXlT7tq+sbuMYJseeBEdkGfFpQOLAeB/oZX4B090FoHKG1BjcZ9v+z8V3nzRw
	oZRX2YvhC0bFiPdG2QGfDedRQ/Bv198errjU9uPfGe+pzMoFpxS0jP87MiaRk5RE8f23c4p0s6R
	x7b6JNAU/svGYdt6A9fJ6/ZrqWgi6Tedg1URx8yDBDdpgK0ECK5uK8svgrKISopEKI4xoCDOad9
	7lLInP76Hs4f7jTLdNvRBIvnqRaEkQU2tjStj0wt727xxr9kEFprysbn6GSwzktsb9C+5HFjKpL
	i/nu+DTpayxgM9fpovsd/lSMqsYtmQu1GH73qRXu+sShW0onRr29Ursd0VS+gPSZbOV/HxXHdt6
	IE2u6Yj1cjDl7hRpolczWq2t+rJmk4gOrOM7Ec67QXNPqZdsrEy20npRnCHRW1uaCf7n8KyuKW7
	iFP5wIDakxKErp/HuWQO87uJQdcqnnEZMpu/9O7iS7M8gbDSLp8mjnLuKW+ZqDm5gCC3x6rOFkN
	kbqehC6wone97EUlvrD3iyhkDhAfgEQ1
X-Received: by 2002:a17:90b:3e8d:b0:3b8:adaf:a9cf with SMTP id 98e67ed59e1d1-3b8c955dfa7mr4950035a91.3.1797040838503;
        Fri, 11 Dec 2026 18:00:38 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b0b:7850::a60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b92b9a82sm3770084a91.1.2026.12.11.18.00.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 18:00:37 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: fshao@chromium.org
Cc: alchark@flipper.net,
	chaoyi.chen@rock-chips.com,
	clamor95@gmail.com,
	devicetree@vger.kernel.org,
	dmitry.baryshkov@oss.qualcomm.com,
	gregkh@linuxfoundation.org,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org,
	liujianfeng1994@gmail.com,
	lujianhua000@gmail.com,
	mka@chromium.org,
	rudi@heitbaum.com
Subject: Re: [PATCH 2/4] usb: misc: onboard_usb_dev: Add Xiaomi Elish keyboard MCU support
Date: Sat, 12 Dec 2026 10:00:31 +0800
Message-ID: <20261212020031.798079-1-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CAC=S1ng-ckoz7bzZ9dmhTedywigfSNVV8FH7FANMfM42Ka5ERA@mail.gmail.com>
References: <CAC=S1ng-ckoz7bzZ9dmhTedywigfSNVV8FH7FANMfM42Ka5ERA@mail.gmail.com>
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

Hi Fei,

On Thu, 10 Dec 2026 11:20:02 +0800, Fei Shao wrote:
>> +#define VENDOR_ID_XIAOMI_PAD   0x3206
>
>Use VENDOR_ID_XIAOMI instead.

There is already USB_VENDOR_ID_XIAOMI defined in hid-ids.h, and the value
0x2717 is used by Xiaomi[1]. The keyboard MCU is Nanosic WN8031F, and the
vendor id 0x3206 is registered as:
Hongkong Nano IC Technologies Co., Limited[2]. So shall we define the
vendor as VENDOR_ID_NANOSIC?

[1] https://the-sz.com/products/usbid/index.php?v=0x2717
[2] https://the-sz.com/products/usbid/index.php?v=0x3206

Best regards,
Jianfeng
