Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280698;
	b=Ry+6pTXu7mJiefcbuUaSK4KZ3yX010bB8CovfmYz0Tz21iRkvKkIyD1eE6OsctYmUnFw
	 gCbLbCnBxwTCg62TgXl+tr0jPf7iIEBbxtFC4ZKqvUHP5OXdtqyf+8MMm1Ovc2yggi1IQ
	 BhfYyQ6UBRjOhrwsTkd8ijLSrjzhXloa4+89qAVhw4GcBJU7SThBiSyNabvysK3SE5bC/
	 W/1DwrONgCMlU7SchpqL7G8WHGs419waZg5wi8irzGa6h48KuTcGy5AooTjbomSyrmx3m
	 6rIC2GT8g2RICPWAjcBeo9imH3blu6Pycj99gmomPpPuBZEfGLRjlyOlh45HAdm7BdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280698;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=5PxtQ/wIjiMSHwxQQ3K/vX6puNtn7Kkjl5AJ0IWrDdY=;
	b=Fp2BEUsH5MxSQogl5rxz8rCNGNZ/XBrW0m593ASz3rA0QbzqiRN8I7pSbgfIP2X7vrv3
	 pw0EwxQnUmLaJYyz75gKgykKVISTR6r1zpghqFosyExQ+/JHMz0pyw1jnSkILuBMiRQsw
	 WqPUSuQ7Cv3h44L2fLoO70PDP0xLK3b+xV6bVHOl9m3+VSV6qaneBgiDGRMMYMpHJTV7l
	 mOLqKsTJOckB8IYaOEfgCFnfKsicCW9ffav/le/qzq3aa5sidAYr+uUnYSJDqZMR0uVrM
	 ef3l5eek7CsGeTd8fYRxKhBCNcR6RFChlg7pMKrX6js5sTaGJ0P6x+Es5VdDviTW5Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIag2n8y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03265606A322;
	Mon, 14 Dec 2026 20:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIag2n8y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 125FC1F00936;
	Mon, 14 Dec 2026 20:38:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280697;
	bh=5PxtQ/wIjiMSHwxQQ3K/vX6puNtn7Kkjl5AJ0IWrDdY=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=nIag2n8ybMBVXFEunjFH2kEe8wGyJmgor3+dED7mMschaqTQRK8uDWAv+Tym1xf5a
	 hGV++iFvll4i23pmF99xa0+3sZGjAviJ1GtNlOZIDiXHPUVUjQwle/bYh/Ux62Ukfh
	 sowS3zr6LPdNo0UeTAEGkRhtsScT76CrkFYBgv6ungVrBXRicXSFR/RKQ2JH436fxq
	 TopoiV/rRaS5bi2cn+RuzK1PGc3dKaVI9iQcZWBphRDZSkkXy9SQnqo294rE7fR0G/
	 XBX5aoXEpAppJkFd7bvp1U34mcCLA2/jsqnr9L14xrOLp1EWcoXoH9FatMTbZr/AGp
	 u+HncjZ0Cs/hA==
Date: Mon, 14 Dec 2026 21:38:15 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Peter Hutterer <peter.hutterer@who-t.net>
cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
    Siarhei Vishniakou <svv@google.com>, 
    Benjamin Tissoires <bentiss@kernel.org>, Ping Cheng <ping.cheng@wacom.com>, 
    Jason Gerecke <jason.gerecke@wacom.com>, 
    Jason Gerecke <killertofu@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
    Shuah Khan <skhan@linuxfoundation.org>, 
    Randy Dunlap <rdunlap@infradead.org>, Henrik Rydberg <rydberg@bitmath.org>, 
    linux-input@vger.kernel.org, linux-doc@vger.kernel.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] Input: add ABS_TWIST event code
In-Reply-To: <aw-3US5YGXayXGbj@frog>
Message-ID: <9s067623-nn3o-2ror-10o3-9s1q50nooooo@xreary.bet>
References: <20261126024337.4168845-1-svv@google.com> <20261126024337.4168845-2-svv@google.com> <awfJCmpYAxF5uUfm@google.com> <aw-3US5YGXayXGbj@frog>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Wed, 2 Dec 2026, Peter Hutterer wrote:

> Either way, not sure we can do much about this. This patch is
> Acked-by: Peter Hutterer <peter.hutterer@who-t.net>

Dmitry,

can you please Ack it as well if you're OK with me taking it through 
hid.git with the rest of the series?

Thanks,

-- 
Jiri Kosina
SUSE Labs

