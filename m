Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877102;
	b=EJb0B+AlG5N58A1kvQ2iafM9biMFqi7+wW4FtruCTlhfEPlW9Ror7QEbADXwJCSErxNt
	 meOrfDp4Kfe7wdJDSuIbza+Wrd5O3Hy57H+CZz4/6ByfseB1upRM/CuWm7MalGaDMrdgI
	 0dL6KgtUFuspO/JWT8qoaTRqfY+q3QGJUFB7HmV02TUIrsYL3k1dNSiVj7+5RlcxnxkmN
	 kGbazjoObpHDbPJsPD9L5rLM/oISloNxCl2pAr9MqxK/cSKIc5ZTcEIn9nnQJNwkDjAv6
	 g2cc3TxRHbRJENOpW05fU0L4SHWF2rr8nxXGU8r4OjwDwBoRuXE6xYW2VjAi3Hp7SPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sut8fxs2dhXYQ0BhQtu1URtOHnNarlhs5lxx1cYVFbc=;
	b=ripdaeATwMaX64nfdkREbxAShVI8A4geb+5PfvLIM/qtXAosHdym93SWIAvrvUWpKqE9
	 q8XsuuhcOnPhOGabu910VNfwVOKJ6pZAEA1HcM8uMI+FmVWPOfF20a5V41KALtaFe5ZFH
	 eCvRC0VLd9M/KJs26Y3/Y3DXIO/JGLy39LAyiwJd/GCQH5RHWkAnJTYjXM5GgRiwx7noY
	 /IBm+voA+Tmom51ARLqWCWEClJndQcBJgHtHGRUHqYoWBeek54TjHdVfGTfT187KHbbSw
	 uftnxODHpo5PPnfXZk68ZX0JmscCdU3CnGkd7mZ7BWS+k1hSWUp1p2u/A3jUvWPh9KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zEwqkm7a;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC13D606EB20
	for <linux-input@vger.kernel.org>; Mon, 21 Dec 2026 18:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC13D606EB20
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zEwqkm7a
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab58f2d41so48248eec.0
        for <linux-input@vger.kernel.org>; Mon, 21 Dec 2026 10:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797877101; x=1798481901; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sut8fxs2dhXYQ0BhQtu1URtOHnNarlhs5lxx1cYVFbc=;
        b=zEwqkm7aGvAt9cWDn4li7ayo+iWayrkwn9nPWDXlIKRByuSQd18c1kqGBlQ2gfzEwu
         5McxttT89c+K3U9MTLrlc4rnpNwHNEETlsJmh2+vtxSOGoEfan+WdA03ArPgarKyyFoQ
         Joct3Zab9a4xe4S3Zg4NQv0cbHYNEkBb2e6T3d/LmfXAat7ulTwNgC7k0FBCVhQYrc4Q
         gMyAH1j2s0jYc2rTUXuxNH49q54gcRhb2ocVfWVFPOAJ9Qrz8Dvgv5yhr68HBQ7UJrKT
         vVfAdOq/kqjF8rXG7TqRnw3FYLRPvHNE2B6JY/GiGXcdFeIqDbC6izGv+z4FPWL/bwp9
         0Spg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877101; x=1798481901;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sut8fxs2dhXYQ0BhQtu1URtOHnNarlhs5lxx1cYVFbc=;
        b=kHhJhixdXfhYZxd6Lk9Vf35YAY3DVk6mBq+2ZTlFs626ModkZhgCMsJVZ/I57D4DYB
         0KivT4hcv16TpWJSXw6ytZZQL6JLcMkybzOzF1UTgWTUBo6IUJnvEqxl012Xb0dpsOHv
         2e4ubFlp9sJyqY22xmYGC3ZWyqsHERlWtTKr8XKqx1VMkb9RJXubC65DsnntDAWGK9b/
         wNSP3qkDV/VdSLyfV7D7hV2lpZp8w8g3nbtOSb0V0dcdDv9TUA+7hxOZAOtiLavRjm4P
         55nWuzkc0ykVrjhJzNIBsyS4NDiTG36P2FwifxsnTsNMG30Yrul5R789U5uD0BZwumO5
         JA1w==
X-Forwarded-Encrypted: i=1; AL+hErHC5DgfiouNsEH6aZpY+1wOBGPlnPjtx6G4tAyNuCHVvr8N8FULAoKtxpSLDdN3UhqSa/X39mRL68nJIg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHJ8rH0Zc1X7dUxyQriBjzJB2xDy/gnjRREB2XmlwAj7IOkBGVG
	kp43LAcpm01OEDIt/dWODaUDftk9kmL/ah1Vcb+ky0yqh8x6vTJrjjgS
X-Gm-Gg: AZFdTZezvM8NL5iOFUm1ntGht4I/WyD0uXitcHm5Hb/EmGit5JrfqTf7i/XT8LhjZS5
	OsGMlJ5PSp/zsgW8aWfktRvRpzDIWD426stoAXBBlBioytKHJEr9TIPyjqxct9ulm+tEsWQD8C+
	SURvPW6PNTLjyeeo6ubDwKYUr+0SHDJWlWd8C41x3YndlYTD6Ew219fGAi8AQvi+f+5A21BOrvt
	2MX72czS8XCVHCB8ev6LqoWQaSQ25w7AyU/XBRXNzV0AthrV/2Qwq+6pqRxJy9ZfhvtI/8fThv4
	PBA9btVmWKDg08ZBTpaFyEDISlzP+6DeqwuCk1XbnAZL5D+hJxV72hvf35PFRy6JEwNj/qskinh
	Pjf9YFvIMTx/hK9P3FPqUW/UsD49xfcafCHgwdWuGq7E3WOksvlOWl8mNXY6ADLbHZwKkvKteI8
	fVUS8mimGT7H9F4vZI1o6MKbMzoIu8v4ZlGkCkydsRCH+wKaexHSnQV9cKPXYKrsRYvSq1LCEe/
	WqATP4PdF3TZur3DHnRMcNqwXkDcgl3zr0xh3KycCdg4n9BvynOcrgxp2LHb0RycPbXcOCuH7To
	+BcGTCyXrfNuTFekCzeAvqJl8NZMxAQLU7ZbpFxungJrKELuVbgKprODzhrNn958HpC4O1hCzrm
	1+pb7C92K0sF8hIMg
X-Received: by 2002:a05:7022:e886:b0:1bb:1c51:64d9 with SMTP id a92af1059eb24-1c1506b6a39mr9523529c88.20.1797877100838;
        Mon, 21 Dec 2026 10:18:20 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm25273426c88.12.2026.12.21.10.18.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:18:20 -0800 (PST)
Date: Mon, 21 Dec 2026 10:18:17 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, stable@vger.kernel.org, 
	Manuel Ebner <manuelebnerli@mailbox.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Jonathan Corbet <corbet@lwn.net>, usbb2k-api-dev@nongnu.org, linux-input@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] Input: yealink.rst: Fix wording,
 quotation and typo
Message-ID: <aylspqP1QxkJMR3d@google.com>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-359-sashal@kernel.org>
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
Content-Disposition: inline
In-Reply-To: <20261221171316.1184659-359-sashal@kernel.org>

On Mon, Dec 21, 2026 at 11:54:34AM -0500, Sasha Levin wrote:
> From: Manuel Ebner <manuelebnerli@mailbox.org>
> 
> [ Upstream commit e0e7f6cc8d81ef39293fbe0d19141680ec414599 ]
> 
> Improve readability.
> 
> Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
> Reviewed-by: Randy Dunlap <rdunlap@infradead.org>
> Tested-by: Randy Dunlap <rdunlap@infradead.org>
> Signed-off-by: Jonathan Corbet <corbet@lwn.net>
> Message-ID: <20260908115551.1345764-2-manuelebnerli@mailbox.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
> 
> LLM Generated explanations, may be completely bogus:
> 
> I recommend backporting `e0e7f6cc8d81` to the checked-out **Linux
> v7.3.6** tree.

Yes, that will undoubtedly be the most important stable fix ever.

Sasha, you may pull whatever you want into stable trees you run, but can
I be please left out and not CC-ed on this crap? It is not good for my
blood pressure.

Thanks.

-- 
Dmitry
