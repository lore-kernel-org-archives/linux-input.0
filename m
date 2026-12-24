Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798075968;
	b=p4ExQkf6UxLdYyVMVfQbL32iU8IvFqN2cjx7ZZb12J1u9INYGtS4nE6SUb6kR9otq/ZS
	 IUjGT7La2NrNNOVFN7iTLdrXjwrbYQ3xTSZFCjDBVSESRv3yp/8rCJxHGfiQnGnjMWoUW
	 ybn6TDWY3it3vRAhIRzk87bDmcPDAh9SiYV5mWL5n0PAdUjD32hM5pXJINSrau8GT+pOf
	 qXki9lQQ9cJOw6XaIhpe36pTGlaALr+sYCT6NTAkQV4pUadN/R5JBUClh5Vhv1snnRKxM
	 dbTEUEsyrd6DatprdAwOMzYHrC0uybQOn878V77zkhk3OQjUsKyV1ps6kaBANOFszNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075968;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=c9ZWdCPMVVqudlwkEpIl4ntMXDHotjEQWSgfINpEobY=;
	b=o9TihO+2eCRzwCM78BE90uSchwFuTAQkr+4LXYuByHp1RI8zRrV7hnbQXRJk0Cdh3lUY
	 wCfevVHNfu1pYcopFnfENwAICnI2yj6B2gFXmu06eIRpgTU1Gv4LVmUKxFJxn0z0fyNsD
	 VTfkyA5NhAyYaeUuMqpxp2NPmm2XUSNDLrMRcH6+Tzmlo8IVm0t5jwmoEnLwpzieiuf9N
	 2pEkSMoihBxfpQ4QmScjt0tb4GeVFQ18nSkrqr4rI6eg5wSrdb2uIlq6efvDdn2g+pGUU
	 Pvd9n/5uxs5MxSzNXRPS35rqLGp7JUWYZFrOViCKlVctZ7uy/wpWW9mN0OK2XjWjwPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=Qwf53b52;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.50
Received: from sender5-of-o50.zoho.com (sender5-of-o50.zoho.com [165.173.182.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CF0606A31A;
	Thu, 24 Dec 2026 01:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47CF0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=Qwf53b52
ARC-Seal: i=1; a=rsa-sha256; t=1798075962; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=FMtdTWSwFlBK3GLm+9qb/d8U6clvQHPynW+edxOGuqW+ERTXkfU1HmgASiKnvC6fNg0FVZXamjPdveqq2qN2M2vYAHLDPbobCIiMnrrhAUI7hC0WfJ7iAQuTE8hCYfsC0r9goCLmrZpdqGEPgqkakekesjiSooss7YYHXVT7PGI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798075962; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=c9ZWdCPMVVqudlwkEpIl4ntMXDHotjEQWSgfINpEobY=; 
	b=AIaWHDGfOT8Orf7tJTBbBQYOx3AzCaWwpql5yIcSmVlzx5DCCXix2jSpzie50SFisSnoA9jPgE85yelulgHF1BplKsmlTZuk/GCgceDimfZkwQt4TJCvF3VVq2mf6PIYni2krm8s1x04sTitkiRH1ejBNe6t7Kgo1FYdRTpY1CU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=Qwf53b5280aqyQCZmHliQTv9i2GZH3KIENKwu+0T0CYC7jNth4WAaPkInc747E5VnW0XZx+zcr1d7tEQbBmYVgrFkZ3YdG1uNwxEyBgXPLTAcvXXEDCTwBZ51mbDSwbgBu4haC8eUGTQRlCzVPGKTnPaEUfXanK3IEVNf8lasvI=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=c9ZWdCPMVVqudlwkEpIl4ntMXDHotjEQWSgfINpEobY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798075959018344.7434863670089;
	Wed, 23 Dec 2026 17:32:39 -0800 (PST)
From: Brian Mak <brian@bmak.me>
To: Sofia Schneider <sofia@schn.dev>
Cc: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/3] HID: hp: Battery naming, validation, and suspend/resume fixes
Date: Wed, 23 Dec 2026 17:32:24 -0800
Message-ID: <20261224013224.1805530-1-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217215752.707057-1-sofia@schn.dev>
References: <20261217215752.707057-1-sofia@schn.dev>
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
X-ZohoMailClient: External

On Thu, 17 Dec 2026 18:57:49 -0300, Sofia Schneider wrote:
> This series addresses three issues in the hid-hp driver on top of
> hid/for-7.5/hp:

For the series:
Reviewed-by: Brian Mak <brian@bmak.me>

One nit though: the commit message of patch 3 does not mention why you
moved hid_set_drvdata() after hid_hw_open(), or the NULL checks that
come with it.

Thanks,
Brian
