Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.247.164.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798501174;
	b=C7gN8+zhw+iGsdbL4Rw74QUI70mc3ELFgnFMrlvZ+sejpCHQVLlPMhm4dwRPy3TFXVsQ
	 yNGaVRwh4ddDNxoFKbghCR2H5MpHp7KhgHyYxEg0tpYTmlUx3nxsaCoOe/C4VD2v+xA3a
	 6Cr5fG65uRmPoIHC/1b90qAUp0x4GVlksuYeGqjKPg6pqlbZpTw6Ud022mHS5g3ePitZn
	 Iar9jE6TTaAvJfSVK17fKHy0HnvBo4QoBz0iVD7qLO7/kQIijoNOQ6nx5394kXCF01R1L
	 ZyxizNhYC9hSy9TOEla1Vzh+1NqxKwtBXUoEDamx8yaQpmcOyrUj24PJSYdEdXUPDmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798501174;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=huf4Cl3HCayocnWM57Gd5eXKGs6wclYB1XXjmue1BFw=;
	b=vGfIokGrWVyffbl8xsut5tgoK0CZjiK6Qos2GL27rRSoNnAAjfm/RoAbHWbghTxq6b7a
	 NhFGnN93VNYQs6oWTVOzczF4IZun9i8Irg9nlsWAu/Vo/ChcdsgsgymORUKLe8rygN31l
	 Hdy9eKq9nrGiF6L6j8wLcoGI8J0B6GOhzh9wVDuVlNgifC99rpQr0ah/yxGjDXwRJ6Gt3
	 LRvF7LDcMECZD3xt4jUVvr0p2tIBc+OW6EKszGgQt3HrLzKsvDbs39g6sRnk3hQJmWT/v
	 NA/5cAQYgMNidzEJxJdbR8HpZ+NTfVrCE7//S+ntEcRtrrsMyWIHh5MQyox2cEcNFYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=koesling.info;
	spf=none smtp.mailfrom=koesling.info;
	dkim=pass header.d=koesling.info header.i=@koesling.info header.a=rsa-sha256 header.s=dkim header.b=jVSQN4KC;
	arc=none smtp.remote-ip=84.247.164.36
Received: from mail.koesling.network (mail.koesling.network [84.247.164.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6053606A31F;
	Mon, 28 Dec 2026 23:39:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6053606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=koesling.info
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=koesling.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=koesling.info header.i=@koesling.info header.a=rsa-sha256 header.s=dkim header.b=jVSQN4KC
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3EBC91320410;
	Tue, 29 Dec 2026 00:39:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=koesling.info;
	s=dkim; t=1798501171;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=huf4Cl3HCayocnWM57Gd5eXKGs6wclYB1XXjmue1BFw=;
	b=jVSQN4KCzfUXOiABIwHfUQ8Kle6OcHFyARIuZyAs3zsFYCs3G7oFI9taaTgKde5l0gJZNl
	Qdv6hLWzxUOywHD/U+XCRMLLxdrBPZIfDgGgidIAQu4ZG8aHxtZsYlxsFU/e9NnNue91rb
	CEGKf0dNUVdZUO0nlW/wZkXj5kWYoOLcaHfgDV8QBwdRI3eYlTRAwCGQLvrMHIuvVmj1vA
	J/FKlyczzRutoAa/pcn50bu3V5WaknR8GhT0Q2lymkU8ym6Fj4ZT5ROEbOvfWrphRPu8Ao
	iYg9C3yJN53akV9MmEJgXHdP8mQvZCvJMqtDQM3VOeBviOwfklhyrcFsTnW46w==
From: Nikolas Koesling <nikolas@koesling.info>
To: Chris Heath <nedlinin@gmail.com>
Cc: jikos@kernel.org, bentiss@kernel.org, linux-input@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v2] HID: pulsar: add ATK Z1 Ultimate 2.0 and Compx 8K dongle-L
Date: Tue, 29 Dec 2026 00:39:30 +0100
Message-ID: <UaCnQVw-TgmzAQzAqmYDxQ@koesling.info>
In-Reply-To: <20261224001131.162638-1-nedlinin@gmail.com>
References: <20261224001131.162638-1-nedlinin@gmail.com>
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
X-Last-TLS-Session-Version: TLSv1.3

Reviewed-by: Nikolas Koesling <nikolas@koesling.info>

Thanks,
Nikolas



