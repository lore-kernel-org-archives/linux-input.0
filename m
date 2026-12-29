Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798566707;
	b=lHTEIicy3VD0+ISm/5i/8vZE0QAF5oBXH8fMOf1BLeRuOGSj4dN+t8w749RFnLuOZmcA
	 WLdF4ktlMn+MaBFTFJ6EhcFpr/eYEcokKTtdg7yW4PUI4vxVC+hb3m7J996FvmFIk00Kq
	 HNsXtDC4CxcARxyYvL6ixVZR7dJ7VUonEEIgiGWPgywc0jIELqHlhVHOuOQN4JM6MOsig
	 /VELTsSpvI9660Jqrxw/r/xIpSU6B5sVFqJhXDazLo05/WjSKvpysg7og9BMhl5nauoK2
	 8bmLFg6zhLpbmHsW6VQ+J/AeElviphgaIaGXllMk+pFZgpFNiJjqoZYjpVmbKugGx/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566707;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-ZohoMailClient;
	bh=PgVuytSTfaBqFdMQKMBELMtWrV3LcKSG8AosYK2vVJY=;
	b=evooeDEB5SuX05dLuxPCL9zaCDHvXcnFMpuOyCxX1LlpHSwBcgeRu4SQOb7lLP3xyBLp
	 E6APBFqPlRfiKYNqTVVNiQA8jwM+fw5zywDeZa0VDqJ5QFqDiy/VSjN/C4Jux68cIDj9s
	 T6iBmoRImdSunajqRy6EdVDuG4eevjCdYOz3/80JvWwFmGUEMAajlmC4spiF2Ux17sbk2
	 VzvnvJEHUF42RTHy+MX4/LMlo0jlN+sBoc3A4HF0Vo8uZKwKqCDZi8d5yYVOlCd/J+T9Q
	 fTFg/V+nbtu6T5DvccsKgUZlE4Z8oCHON8iABXSNk7WBKkc8mKr9o3/EAwlYHQJYTVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=HH2kYbP+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.13
Received: from sender5-op-o13.zoho.com (sender5-op-o13.zoho.com [165.173.182.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC779606A31F;
	Tue, 29 Dec 2026 17:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC779606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=HH2kYbP+
ARC-Seal: i=1; a=rsa-sha256; t=1798566691; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=LXKcZRfqV83ErvOEBqziQbk1gtxngFBfUbpGzVCtBMHTxNoW4fBVyZL0E62etQUXRkGULg4GqmSNNwJ5w0P8IzKPwY9G+HxtrWfMvhr0zF9OryGCmuCqgvuiVPKi/ylAo16BLC8c0Uu+Mpyf0gYxUND7bJlTk0OjMu7UJmnsZuc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798566691; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=PgVuytSTfaBqFdMQKMBELMtWrV3LcKSG8AosYK2vVJY=; 
	b=Orrvl660j1yKxUfSwz/UXLCfijXPY+M4gb+vYc2GV6N4oTKxXK5uX0P9SaMRcZ49VMc1dfAZLzMtN2999lxVs+pu8NPi9AgtcaO5WF5YYsqtZ/PkuebLTRnrlcoILPeRxmLOyVA6T8ZErQxc4b68zSmtr1yzyzp3UTI6WmacKGo=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=HH2kYbP+eZ3j4RTL9Lrc6pxFrkUd+BipgWZ9VjGxfI0+SXA4KwG1i/X3xLWSc/QCLgax+OMskvJZKJ9b7cQ+ntVReY8rAoKVlohANddtRa9GZqBwFHrRRJuTV5mb4UozaHBXB4qMsLf9YER2WeFgXSeyIgKbJ7DzBYO+l+GCkwHXoYObVvwb9csCkOCtogGsU+oyYqOk2iO6r7ZMR4Oe6R7o0iTuhfa1lsp1Z/nvw57girSHYRydf+oAuoTt0KdQiz9gPlvBnr9a/hiC0mgOjwtEnF6e9pbI3Ouwyg05yKkLOfZdtKm8Aw/uJjqVL3wRZKeAtv6SMZD2pvcTTbNQFQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=PgVuytSTfaBqFdMQKMBELMtWrV3LcKSG8AosYK2vVJY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798566689113271.37427669398687;
	Tue, 29 Dec 2026 09:51:29 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] platform/x86: thinkpad_acpi: Sync initial switch
 states
From: Rong Zhang <i@rong.moe>
To: Karlos Abel <kabel@voidship.net>
Cc: dmitry.torokhov@gmail.com, mpearson-lenovo@squebb.ca, hmh@hmh.eng.br, 
 derekjohn.clark@gmail.com, hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
 platform-driver-x86@vger.kernel.org, ibm-acpi-devel@lists.sourceforge.net, 
 linux-kernel@vger.kernel.org, linux-input@vger.kernel.org, 
 stable@vger.kernel.org, sashiko-bot@kernel.org, Rong Zhang <i@rong.moe>
In-Reply-To: <20261014014409.14579-1-kabel@voidship.net>
References: <98c68af25f9fc08500eb818a6d77d0d7@gmail.com>
 <20261014014409.14579-1-kabel@voidship.net>
Date: Wed, 30 Dec 2026 01:51:21 +0800
Message-Id: <179856668157.638923.12756534975604630227.b4-review@b4>
X-Mailer: b4 0.17-dev-106ec
X-ZohoMailClient: External

Hi Karlos,

Thanks for working on this.

On Tue, 13 Oct 2026 21:44:09 -0400, Karlos Abel wrote:
On Tue, 13 Oct 2026 21:44:09 -0400, Karlos Abel <kabel@voidship.net> wrote:
> hotkey_init() reports the initial switch states before registering the
> input device, but does not terminate the packet with input_sync(). Since
> input event buffers are allocated before registration, these events can
> remain queued until a later SYN_REPORT.
> 
> On a ThinkPad, a userspace LED update and SYN_REPORT delivered the initial
> SW_RFKILL_ALL=1 event to the rfkill input handler after registration. This
> undid a software radio block that had already been applied.
> 
> [...]

Reviewed-by: Rong Zhang <i@rong.moe>

-- 
Thanks,
Rong

