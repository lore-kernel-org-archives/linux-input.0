Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636585;
	b=GxfUkIXrDxB0PThC2Gtoe30TziEyky+3oEQRZ8E+nPLfBMFELYKDdeKRgnS4lQTJh5rW
	 Ie7GzCyvpWzLJS6gj/YoIYpuxaf14qzJZfERMMDr4QE/o/JRvjb3B+gEYnRLRY/JHMKhd
	 cAbEtrBIrDiddUZOvA2I1ymXjaffhYO9bZrO3yVEtLff0kGmuzXFn+tUbDuKg01An3OIw
	 UMFcwHM31vs85lErouPPjNwtd649qEajhwQbMEea54uZoGlfQ39/YhGzgPzNgg6zNNV2l
	 5W5Mb+55umyJpl7O6gKm916pN7yOL6UK0333iKbmhKLFpWclEtGy4lWldCaGM2lNeTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yGaLfpv35Lrx3YCAmv7EtQtJ+Zp6d9ijBhzzjyGZSDQ=;
	b=ICIAYx7vchgIdHPVp6XqTl4it6ozDm/63lA71DCdACaQi7RTj10vU+yjc2989/XibCgw
	 pbTWQ1u/E1DLGimP0m+R42fnvg7osj0rFAjIkjowEg6MLdnxGvQcVzVBYIZYLaPuK+ER/
	 C5+iuomjpn10W6tbTWvJni3rJEFMNH0oCvfr7thvK5kRFrXIquZdokMGZ1uIc38AcepNc
	 pOaUsaaY2aY5bYBMFEB5HfS97/J2eeLtB0OmnpXOWgOED10997jhBeCK92wGsC/fklteI
	 +ICPQ98CW88PP12WMvnxxzGak/TsLwfyQ428NlY/RVZyURqEvt/9ISilbOypVt7OgKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b+Lh4Q8C;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C89A606A31F
	for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 13:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C89A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b+Lh4Q8C
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so3121857b3a.1
        for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 05:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636584; x=1799241384; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yGaLfpv35Lrx3YCAmv7EtQtJ+Zp6d9ijBhzzjyGZSDQ=;
        b=b+Lh4Q8CK1tLz+CdY15k/yesBCGsEgsHk+rpWjCdJL390RkL1Qe960yftnWclpHIW8
         WECTt/oHIrwKybkB1dNkQDIgpt9Opng3tmwdk/TfemsQazpI18UzhCLvMjsTHKImzggn
         yJesZERY+g4nRkomNSsODtW19L4GZGAZsJDzk51DXkHILPvxHOMRXMgdUg/cngYM3wqI
         Tw8MLGZtozcQY06OQ6LaWX0djqNTWvbuwkmup3EoLbR6cY90Cy3Ju8b8wOWrTHBtM2gb
         bldX6r4JjZmZvuhKdFSpt9r21/G/Om/vTNqKpZQgCTczOiROk9Q8srWKr5dnHa+FrjSQ
         RsVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636584; x=1799241384;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yGaLfpv35Lrx3YCAmv7EtQtJ+Zp6d9ijBhzzjyGZSDQ=;
        b=Hi9VJzNQ6Es4/YPhmBDyiQCIlaR7V5NXkmAEj+gbv4ftuu6BxPWK48V9b8rqPVlY01
         TVVtVrSYQaaS2d4PNmLisxNzAbcjG610oqnJ6jmKeILo+jnSzC9PHKoYNZI/Q3dN9cAe
         Aqc81J58pRLqc5XBKaBexNhkpwVO6ixA2gIksW6f+zWxVVZNkNzeecvvjuHAoxb44ij9
         ZV2XX3zRourwc6vA2k0an6Y19A5OtqZUP1U753J7HaXGz/h8xp/xGvRaxF5moK06BVIO
         ZNWWftK3akkZtgIecfIH7NwIVkIlVxdtQhZ+murANzw0EkAYWv/yFhcSK/oP4cUm04eh
         uraA==
X-Forwarded-Encrypted: i=1; AL+hErHfyqNEI7aa11MJf5jw2Zqdt+r9v7notCHn/bnqv+0b3zpjWEhikkdeUteYZlzYYzM3nXtoaSwAyOQHbA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFxGjpPZ5kK4MGhBBqAfNzE/0mUuzKdExDuE3fyJwpBvAxz0IBF
	JUpaxeUFFJskJPhnpcuCukgGhw+danzOzcSwIDJAfYNLQW6OSnSlOngg
X-Gm-Gg: AZFdTZdDZFDzWytTQzK72Zwy0eOZsXN+0TBJRVgCy04OeJDK7HCQox2svELUtHwz/pp
	Lt/nu8j7Xnv8n2UIUFPglVbGjEOksyFGQtQaBb5N/2MIVGCCya8L+cg3/wP6/0u6zg5Mz357nlT
	5+VMad9398yVpAx96MYWmN0PuqwCE1qIgd3dvV7SEmqlUhabrzL4OpsOYlDRT1OkDs/lHDI0N9K
	mOT/Kyjj0pmMBMlRi7OUmHZh+POEYRnCC/wFA8iOJ1JgdqbOV8iBC6vgjGuJBzzl8ZP5HepK0Mu
	UQGN1BgXB/hV9mfN+q+e93wnN8JGeWfi6ARwPaMN7qPfkO8T80fLPMbNz3yil9dJH/bRoWEc5C3
	oXUPYvExY4jgcQ6X4H+n07aK9DFV7xteFZitD5qR011+ru/XQveZW4nr+QI95hLAgw0P2gJclpb
	o44SOwH7/g5om8l4noJQNA5KzOBzH6yEcpl4yKNVY58YwXViexOBuK6dKGBmmPKZLttlfPyl/et
	ovQt5PhezAS22COsl6x+FE6htbLQVAJdTFkdrfnHDRWktBFnqXpJcJbrI4j3k0Igjk06JW9v4lp
	3USOuiXX/nqiaOWqKBSCvvXlgsIHZzQpewdMBACfY0Ny/rg6vkRzqzZdInEm0fY=
X-Received: by 2002:a05:6a00:14c3:b0:8f2:3cdd:b89d with SMTP id d2e1a72fcca58-8f274dfd299mr20836075b3a.55.1798636584195;
        Wed, 30 Dec 2026 05:16:24 -0800 (PST)
Received: from localhost ([47.82.103.134])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626801bsm24786323b3a.31.2026.12.30.05.16.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:16:23 -0800 (PST)
From: Guangshuo Li <lgs201920130244@gmail.com>
To: dmitry.torokhov@gmail.com
Cc: sanjay.govind9@gmail.com,
	vi@endrift.com,
	kees@kernel.org,
	lkml@antheas.dev,
	contact@zharov.dev,
	q.tanaka@gmx.com,
	elliotctester@gmail.com,
	ted@mielczarek.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH] Input: xpad - ignore short Xbox One packets
Date: Wed, 30 Dec 2026 21:16:11 +0800
Message-ID: <20261230131611.1745083-1-lgs201920130244@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <9ae1761486e8e9d01203591edd5896d1@gmail.com>
References: <20260708135939.774433-1-lgs201920130244@gmail.com> <9ae1761486e8e9d01203591edd5896d1@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Dmitry,

On Sat, Dec 26, 2026 at 10:16:31PM -0800, Dmitry Torokhov wrote:
> Every GIP packet has a 4-byte header, so we can check "if (len < 4)"
> once at the top instead of "!len". For GIP_CMD_VIRTUAL_KEY, check
> "if (len < 5)" once before calling xpadone_ack_mode_report(); there is
> no reason to ack a malformed 3- or 4-byte packet.
...
> Instead of adding a "goto no_paddles" inside this long if/else chain,
> could we convert xpadone_process_packet() to a switch on data[0] and
> split the per-command and paddle handling into small helpers? Each
> helper can validate its own length at entry and call input_sync()
> directly, which drops "do_sync" (and fixes the double input_sync() on
> GIP_CMD_VIRTUAL_KEY) and avoids the goto.

Thanks for the review.

I have sent v2 rebased on linux-next with those changes: checking
len < 4 once at the top of xpadone_process_packet(), switching on
data[0], and splitting the per-command and paddle handling into helpers
that validate their required packet length at entry (including len < 5
before xpadone_ack_mode_report()) and call input_sync() directly.

Thanks,
Guangshuo
