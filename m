Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505750;
	b=nKhu7Gw6sTS7hSUgAk5O14b9DgRLDPZDifjAm4PZ6EalGatR3nep3i0696ulNyf4n9ro
	 BowgMHjd9Q4iRGKQkrl8fxlH6c8HzFDJWISJn+cpf/Lsev3Cdozha+DNimte+ZT355Irp
	 yve2+no8ZKeVKytrD24tG9zZK5kp7AdvSqTI7XjVr379xOYfMx4vDQNmA5ih9kl4jMUFP
	 59BPsyUEcf8j+mveXQCzqg0uww8fDI6JKFCDzTxCAjPPfVcW5bjB5zENRK2M6KlE8Ig0s
	 crslolGDKHPAILwPMOX+PbMI4LSe+NkbozoKJDF/y5kbdM7/A1gq6UX08sX9/mf9oOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=MrI36Ddkg+pnCfg6rbzMlpc0MjoN/9tQ/P2Z8hQJ/sw=;
	b=V1kkCsOBiXBSkwFbeDjjCsIeq4BrxBjcTNEhKjulE4btIDGvwwn0PF2AyRhCGccIxhel
	 SRaL/pvRE/KN91scBUwQhp+o8MKyjjS6MKB+0VsQqlmkcM0W3fn/qC3zKw/JtWmzCb3B8
	 aJ3yXhud0c+ejTQLd/bjHT5s6GqfK4detv8Ku/VKreFbjQIWEkdwTI5m6TvoK+ILaD35+
	 0vTEe98US1klDZ7PjJItY1Uf5uuNEJaLLnEPcZY2wJ8Bmq1zygGmuD9HpWowg3TlVdoXO
	 KwDRSvdlzQhc5YxiedLUcXxr/UGiyetNyvY9YfjuIQezi47lOiWLX040xXXWzuqB4EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j8kjBHf0;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A8F606A31F
	for <linux-input@vger.kernel.org>; Sat,  5 Dec 2026 21:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65A8F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j8kjBHf0
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5235be7be9so318729466b.2
        for <linux-input@vger.kernel.org>; Sat, 05 Dec 2026 13:22:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796505749; x=1797110549; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MrI36Ddkg+pnCfg6rbzMlpc0MjoN/9tQ/P2Z8hQJ/sw=;
        b=j8kjBHf0r4CyFeuQbMOuY4zekZSZ38CDOvRpsCiRUf2nZ18ZtmVEMf40ibwoMVnEqd
         PEPmuLLBxI+5MMAIb8ov3/QzU06Ns1Ytl5/Y5Ctua6zxKhDitNs8JTkP0l1JzFnk6opl
         FjLy47odj8VVRA6SDElse0o3mEnCV3ZhaEcf10W++LALPQW1BdpRh1uupWr1uIUIBspn
         lIvKKiEARTyxOjObYl7ZtuYqzJqC3l9++YAWku6uS1Qg8pl40OAzJisXYP/9SeD7N8e3
         tEDCF62p4wt9oD2LlCDTx6v0Z8Ac5cq0oiy77/6+pEkQNrN2NK88h0g1Uq5aTUpqGgDB
         WNcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796505749; x=1797110549;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MrI36Ddkg+pnCfg6rbzMlpc0MjoN/9tQ/P2Z8hQJ/sw=;
        b=gqA7T/ImFYJxHARiTzGjrN2xSUwIu4ej1TGlqZWI4nccCBWsocYFuwf+UYot9Qrz0j
         IBvvCEa6sSFQp+LJ/RQ/QbS6wesJ8dvPuMDa6qNnTIWa7i+yl+0m6ZTCxb5Xh06P08u4
         LG61z64mrns6SdIiE/jgzl111eccL0JUUhZskDpQjchc0Fw1MgzbCUz2bDVrA2zBgask
         0s7qd/BrNANvpBxPpTHfhFIL09sramowNsQLtjqt1ry9XBw4/rloHvHcS3jbmxi+i3Hh
         Lc3+U/jMh8XLH/DhO20yk0CaYxilPL/6TDBKE8bSFZePvCP5HDfArh1YvECNMY+NqaAU
         gGdQ==
X-Forwarded-Encrypted: i=1; AL+hErG6gJCgV42Z61cwlthJkrOtfO4DhJDfwjku7O6J/0UUWnVBDVtY+MliAbbpUBJXzxCO2cDd7dauVfKSSg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHnlQAaF7Gc1Mz7ax3JjXkoStgoS+/lvX2/2q4nU2UcXNZ/0vxy
	92LiyNglrbZpRzDSIy5465VsOBpEpLMV3sgnJghHEbySIO53mYq75EGA
X-Gm-Gg: AZFdTZfTE3qCs/hlhdqDLsbCL5E8nLVCwBkcdOfoarV/D0X3Ki0UOmowSek5AzXeIWF
	BExnZQagx2NCsxe25Z0o3bTrzrZgJ2Ei4W9N3OGgXAKD2JQmdNvaeY/FIVha6Pukbb2Iu8eBAOm
	zbrWxCV/49dve5HDrOTHCF+z39axpXhL/wMN16nlCHSKTIWadOQg/lMOt8JPKMTZ7QfbHyazTub
	QT9ujlShBezrHZqvhRueHifLNzIv1nIvkzTYegQzW26GsWlTcGYP/pk8OQKhyuthQ+ApWuyKsum
	NnI1iGC1z3D2r20QlQdFvqkE0uYwsipOWXzidR9GXhZ1UlJSv/rhWhQo+nFfc+C1v6rNxbwS6SZ
	Bw78XyPredcNBr6QJ53D3vk17rR8Tgo8f6wrB5RC+cFijbM+KNOIrivgKgjWyibGvDEuupoxL0y
	qTYzx595Hu+oTGN9986k2t4k9x9pCuXvDGxp8Ng2i+VkuWiHLljDdVyIP+XcIpoVwMzl8yq3XHF
	uUVVgRFXN2YJbuKA3f0V/pmtuKpeL6w+l+wdmtZHlUWmr26X82LupBv+X6jj/wYNA10HVZ3Td6Y
	8XCu6PABmIQs3Acx4mATxyhLqezDM3RYcBlB0xBCQhtDwHH69v9NEK1V71VGKwO96Jf/0SiJpg=
	=
X-Received: by 2002:a05:6402:3719:b0:6ba:b1cc:a16b with SMTP id 4fb4d7f45d1cf-6bcc1f2b538mr3176414a12.19.1796505748665;
        Sat, 05 Dec 2026 13:22:28 -0800 (PST)
Received: from fedora.localnet (81-224-151-184-no600.tbcn.telia.com. [81.224.151.184])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfa1eb9sm2030853a12.12.2026.12.05.13.22.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:22:27 -0800 (PST)
From: Erik =?UTF-8?B?SMOla2Fuc3Nvbg==?= <erikhakan@gmail.com>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 martin.oberleiter@netixx.it
Cc: Michal Pecio <michal.pecio@gmail.com>, linux-input@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Martin Oberleiter <martin.oberleiter@netixx.it>
Subject:
 Re: [PATCH v2] HID: steelseries: Fix Arctis 7 battery reading 3% on
 overlapping requests
Date: Sat, 05 Dec 2026 22:22:25 +0100
Message-ID: <npYpZnmtQLKdTiiymy9qeQ@gmail.com>
In-Reply-To: <20261203-arctis7-battery-v2-1-5ea29f516329@netixx.it>
References: <20261203-arctis7-battery-v2-1-5ea29f516329@netixx.it>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

On Thursday, 3 December 2026 19:23:07 Central European Standard Time Martin 
Oberleiter via B4 Relay wrote:
> 
> Erik, I missed your "[PATCH] HID: steelseries: space Arctis 7 status
> requests" from 24 October when I sent v1, sorry about that. Both patches
> target the same overlap. Yours spaces the two requests by 10 ms; this one
> waits for the connection reply and does not ask for the battery while
> the headset is off. I'm happy to go with whichever you and the
> maintainers prefer. The testers in bug 222298 ran this one.
> 

No worries, good that you missed mine as I prefer your solution over mine. :) 

Cheers!
Erik



