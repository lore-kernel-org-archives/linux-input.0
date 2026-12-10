Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922812;
	b=tP48UMluHfVrEUZHhwctH56PsRko28dZwv5mtVnHH/m7lU37o3ilcVR2Hk9aO0jkKJO5
	 tCZq816C4ygoAHuKW2LC100TpB6WiH8GkQyGo7Of6h7sgeKGy3vsUy+GVAgVCekPtE5jO
	 GWJWGdspcX2KpfbXcuADl/8viBmdTcKWNL4LrhxyyLvuS+NJaTm5wLKnCO89nTpxtviLK
	 70jg7TwiVIzcIuxxcBnZh9xkTbui6/TRgaAg8F46UE1Q2h1Aijr/WwTQKpHIitGnUeHYF
	 Rh8PNnNoQiimSsi8MqvjfikPc+3Crc+SNrh3sFgAR6X4MSWIbjsDwII7LP9bKNwNL+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=SwTqdoF/NXmJcOKaqn/maZLEohkJsEzLEOgR8pkYLt8=;
	b=sZH73nkr2nP+gMFX3UbjLRMU5o1u/KbXwFO37P0bPRj5QbYQC1zCk/lPInznrkuW1Ukx
	 MglBfREfXyO/8Pq7vg4dBPZFWyRurY+jQzQeYZsvVj2jgF/XhUXApfU6WSc0I8/tjKXz+
	 27jRwq3FFP69LfKhYBIeq+EzomNKCbBky6fTtE0UA8wh57+AbLdH+jrfpLfCAt3S8Ulou
	 ttN5yMH8OetTXM41IXqWsW4yEpdZPH9I9HUTyrOgZKRpdieh1WRC07wu19XXqdi6TZj0I
	 tgQXL5Y2vvguN+QnD9LLrgJvrzQMP+0MSV68JQ6evArlCz96AMPSBhOCLzW00H+3TOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8IH+okX;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCB6606A31D
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 17:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CCB6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8IH+okX
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso42605a12.3
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 09:13:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796922812; x=1797527612; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SwTqdoF/NXmJcOKaqn/maZLEohkJsEzLEOgR8pkYLt8=;
        b=b8IH+okXyXJrIa87o3G90dYTh9im6cO61q9GyXuI7G9X/oX3x4EHA3wU9SD7/bZfmB
         W+JMIQhb6rqx7wpNLnCSUM3zfiQpLKRooPFx3zR1oUt/0Sn2QYlgX3cTj3/Di8PZaWLu
         RZ6eqNbAbRQXMfCeugJP20JLIr7qoXD+o1lIkdod5JfHMuFsF6BWyJ93SjfBSDP6DJHd
         ubqdSxCYU2Q2k3vcS64UHH3sfCsloKu39S5YMJ72ihbXRhYHHIcjEypRwYA+FkQKZ2bP
         IwHviItpbRcfdtjChltczxTVVVQdaz/wkuycJpz8qP1yv/6gaFXNqo74zKk6Cbh9YGZK
         eMgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922812; x=1797527612;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SwTqdoF/NXmJcOKaqn/maZLEohkJsEzLEOgR8pkYLt8=;
        b=sIWJPTdEKHjebp2ytcGwJk5QRyCBYgYTC61ZW7CXNVUpPEGEcHj/fXoMI7cL9LsQHa
         pqAUrphXDWvwbCdQNfis/7LP3gnWjTRH5oEZzQz3+3iwxbpoKI2xBPEJf5NydYABLYdk
         l5K0K9o59lRJyHkbUlW2Fn6bu5hMeYnnQ78EZOIn4bR4cEvYkXPVdm+63e/RSlFNhesG
         mlb/bamc9e2Y7uf7GJMl17qXvp8eqlPbIsTA+UFQizD3yzZildl8o1tualoy9ljjEqP3
         5Af5Z6w4qmjr68ov8glJNRjsI8DNb0sR45+P0TFSpwTDv49x5XuozKCAdNZRxhNxevPt
         SVXw==
X-Gm-Message-State: APuU4Z/85WnlJI0HC6H5cwOgf4ymeU8SrynZjS4zhOd7Khd78m0akLEd
	wupXUSejzDmlQkSZLUCzOwjnENhCPHXFHapvzAM2lGJf4vleLYqL4G+n+m7jIAdryjjyUw==
X-Gm-Gg: AZFdTZeKB8TDdZStTmaBts4xcSsZwV0jE/BFNbOiiYYHRjarMmZFtiegZVqWb+nuJIa
	Xem1o21boIcXgQPo3bQEYjAy33N0RYcKmD7AjysqULXLjNb2ky3mmKU9lIgrfB1BHsA6CopUq2z
	r84KWE2TdNUn4Jom1djIqOUdE2F47cq1n9Du6rIXctAgvX/vKFpqFkv4txru3BwNhSkYTmvS2A4
	czywggYH+EZxhjJQfPk1uJVQktUiVkJ7QA0135m9wwmKWwM2HWGb6EG/EeLenb2jH5R0g7rAOnr
	yJ01OyhroZwGjzvmwASBattJ6BB6y4T6WEj1VpSZxnxQzp9AzN5ORrbmzPArJiilDoNl7rfcqu2
	4x2gIJa4YtS8LUq+/QxXEo7kmLIrAEsNTxZWI1mVMwMXYzudmaJImfujykcuRl2cbTdaMBYaDrx
	UkakH8q/fy2s5BD4cMdQ+N0YRk40NGJlG2CN6Km3y+7yFSJOODcukm52gNTO7AEp/nJUP93GbH4
	OolHFaP60EoLGW4WduhMxKZ99trZHFmgcgQOWuOO6gr4209flOIHYh5ggER4jpWrhKuKym+zwVM
	g10wp1fm3V0gPrkevA2ztoqm1hMkfg9aCReyhCfL9u3CyUhheqJb+ZoUJk3q7+VKHhzD/mFOwPH
	jHIlzeG0ap1fyvg==
X-Received: by 2002:a05:6a21:a4c9:b0:3fa:a265:c974 with SMTP id adf61e73a8af0-41c5aefffc3mr7329608637.35.1796922811714;
        Thu, 10 Dec 2026 09:13:31 -0800 (PST)
Received: from [198.18.0.1] (ec2-18-178-30-16.ap-northeast-1.compute.amazonaws.com. [18.178.30.16])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17471dd11sm3811686a12.17.2026.12.10.09.13.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 09:13:31 -0800 (PST)
Message-ID: <9dad6bc2-d520-449b-a5cd-9b80004146f2@gmail.com>
Date: Fri, 11 Dec 2026 01:13:28 +0800
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Edward <1971701189a@gmail.com>
Subject: Re: [PATCH] Input: xpad - detect protocol for GameSir 3537:1004
To: Christos Komis <ckkomis@gmail.com>
Cc: linux-input@vger.kernel.org, doublej472@gmail.com
References: <20261209003950.23093-1-ckkomis@gmail.com>
Content-Language: en-US
In-Reply-To: <20261209003950.23093-1-ckkomis@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Christos,

Thanks for working on this.

I'm a developer at GameSir and would like to provide some background on 
this issue.

The T4 Kaleid is a legacy product that is no longer actively maintained. 
Due to legacy firmware constraints, changing its PID is no longer feasible.

Unfortunately, the G7 Pro also uses the same VID/PID in certain modes.

I think detecting the protocol based on the USB interface descriptors is 
a reasonable approach to resolving this conflict while maintaining 
backward compatibility with the T4 Kaleid.

If you need any help, I can get my hands on a T4 Kaleid and test your 
patch to verify that it doesn't introduce any regressions.

Thanks for your work!

