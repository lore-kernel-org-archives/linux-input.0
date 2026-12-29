Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544855;
	b=ic3JzUaXvVX56Fd31DwU78U0Q7VplA4eIDl+vH+ICv610dDeVfxv7m2eHVCLoRPF79Kv
	 6on2eZ8Hqs/MsHAyFAbhT77CRk5JmlkIUKgMVF8pKH24OT/hRvB3nOnjlBnv8UgWZ14ae
	 8TKNtCMOxxqxwOtBSEQTUptf/vpgaxPRvYsxDO/f/CM/2OT6mFz2EhQyhOf/ZJ8LBj9zB
	 5iHRvM10lU+vaSYgOMek8g8mK5KSYONlih3CuCrotHIyTm+Ri8BQFzKWyRB62FLZxu8Ny
	 JXv5UjKjK8gu8ug6io4hdI5uUCvxp4JttSIsxvvu/5TF1PeHSqzcO+kRhKFtbSXlqjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=knNIF4KO8orYum1NJVNvTYpiPVTc/aWmuk9x8VvY7O0=;
	b=H+BdK38caOjV8/+xwoQ5Krxh75DC4bhMbBYCqFtlQbIxZz6gjabtkRgOmZ7lBI0SBJGK
	 01cK4wkHYB00KC/l52ExaFljzREmEcRNKqFNEg04OgJOKdxfFH3fS0RxnP6nckAU//G8K
	 q0NgjrTJsCkDXHcqTfuBeqF+cMXryefhzrzYZWYXpmaBwqIV4wQdQ/kCxS51WE2XLbSVq
	 0kkx/xYmhBYCPEnmXnRGli3qgrjYtSbixy2ZVlRG80pSPldjy0CO68Rdq+GiGQX7LL3xH
	 MafN9N8nBBqvJ71jBzFK+4rCCrYk9yX55RhWfEy2/w3q3jP7z1Yjld24D8WVvRLzpPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s59QVea0;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 969FD606A31F
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 11:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 969FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s59QVea0
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso1868827f8f.1
        for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 03:47:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798544854; x=1799149654; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=knNIF4KO8orYum1NJVNvTYpiPVTc/aWmuk9x8VvY7O0=;
        b=s59QVea06dvy0gjEeASE/mt9WMuYyje3ahIJa6whB8mH/HgfVLBJsBKT7u8QwjBsh8
         txjoc8Grid0davhwULvCxVxRnREhWQDsMw9o8JY1OTiW3qajd8cJHUcc3FcqCetAdpQm
         IsvBw/nP/RO1MceL99gWewJ7zQMNl9w0ndJx0UIDvi6keCx2iJdlf2biCwkun2JbX2s1
         ONJ46QUOidQjzmLTjWFsw0wSYHvlZgtK1RrY7+sNn3KEuDuNeO0xN/G6djjT54gqDAGE
         ADAaUdBpcQB2MPSsfCi0LX7jxl5fSPJAtT34Lq/CtzqkjOn8K8/tyBQg053AGIrXk3Z4
         aFbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544854; x=1799149654;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=knNIF4KO8orYum1NJVNvTYpiPVTc/aWmuk9x8VvY7O0=;
        b=hdDK5E5w5p3fwjMEnXHyAlRO1VLxDnuWc9ZZXh5Jz5QBQ014hIanHJK31Uri1x1uMo
         uOiYHFtS4SIz1lXyzKJH2CNIMmQnJJpbfwpv68IBZ2G1mpXgMghYG77T9dipA5b5mNwQ
         qEjDXQmhJ3rLRQBFGhbJiXQXdwmnybd887GMRnauKIKrJoeOcvpweuWg/CnqHRkFx3Mr
         dZ8jALabDTD98qH5XahSFp5EuUIywKXN7QWdT5nWab4DjmtPNfyEu+KaJd4TEjT1x0YD
         7ZPipKazT6SH6T91Kv4QSlPXj1uwkJ46mT4zI4nJ84C83GuC7zDenJYzn/gtFeKAl9Vs
         Ef3A==
X-Forwarded-Encrypted: i=1; AL+hErHTSl/DeGx7lIYNWiAul3rMVE4q17XPllcQ1rxDf5DNK2qsNqKLmxf+VE+3XMC83GD9bkyDn7+7FBE2uw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHKVh5i8NsI/HvPnYXbJSXSuMfNRXgSs0F1EYHgKuzA0vZpDA8a
	ENLbD0bp9ytWOO6SwCLMw26fiAujxQG8OI6F7ZfHAL65V/F2z1MfUVCx
X-Gm-Gg: AZFdTZfhWlDoCfv356040oX1UHH9soqWPSi+/EXslQ9+XjJJTl5by4fRYra2RdOmWRh
	SZknldS4RazdF75bQFjjuHo4j8iGTLjh2Idp6VEKHGLSIyxS0Iyrb5cwaBG7VWwssJKorN3zegh
	rJG4j1if542qWa3Ka1ryD1e8Uu8lSdCoTtpSu2yMrXCJAOidBrfiLLe2NjsYj2tETwiTR6O1aKT
	wyu9Ead8uHASz5LKWGWQHgikrpnzK0Rd5i5loQCiXugKEUGVjHl3Y8Hkb2ztkYt/oJVO9jrE0WZ
	A+OQfzdRQBkKPviN3GkU9gw025MtZzabqaYfdsarlsgZwPIoc5YdngVa0UE8EXOd4YjLFbdZLcu
	+AIEhZerdi/iSWaIxQ0TVoUFHjCm233XwQiusoIXrrtIiX8LF1EZnHLEnPHARXXWvEWxpbVnkX8
	OBhnoBVFQdmH3LEQvr86uJ10lR9obEHtHcLQu+/bg5w30gzCjQAmoIEdrmI6SXTW2IskTZJp6cA
	lcdT90EfSeTXMKowybht7WRG51hXpQI3AbmRbZvce82AQmAXLv1RLcBbizUtlGkw1IXSXJClWXr
	1Jjoii5socv2PkwSg89VcPotxlT7WZVG2gVGxBpLTsx0czYDLyBAL8YwDuKnWm0NPVQNlHJihFx
	exCezgaAikhWVNPOeUxKSqT9ctztxmGfJ+G5tDhUw
X-Received: by 2002:a05:600c:3e8c:b0:4bd:a0a3:4dac with SMTP id 5b1f17b1804b1-4bdcf8ccb48mr341962025e9.21.1798544853849;
        Tue, 29 Dec 2026 03:47:33 -0800 (PST)
Received: from meven-thinkpad.home (2a01cb088745e00090de407b41070a01.ipv6.abo.wanadoo.fr. [2a01:cb08:8745:e000:90de:407b:4107:a01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm50880851f8f.26.2026.12.29.03.47.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:47:33 -0800 (PST)
From: "=?UTF-8?q?M=C3=A9ven=20Car?=" <meven29@gmail.com>
X-Google-Original-From: =?UTF-8?q?M=C3=A9ven=20Car?= <meven@kde.org>
To: contact@nomoworx.com
Cc: jikos@kernel.org,
	bentiss@kernel.org,
	lains@riseup.net,
	michael@neys.be,
	linux-input@vger.kernel.org
Subject: Re: [PATCH] HID: logitech-headset: add support for Logitech G325 LIGHTSPEED
Date: Tue, 29 Dec 2026 12:47:28 +0100
Message-ID: <20261229114728.1639856-1-meven@kde.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226-logitech-g325-v1-1-8e16bf170248@nomoworx.com>
References: 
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

Hi,

Thanks for the patch and for testing on the hardware.

Michael Neys posted a v2 for the PRO X3 [1], which adds a model table to
the same code, and the two patches conflict. Could you rebase on it? The
G325 also uses report 0x50 with address 0x23, so it needs a new model
with offset 1 and battery tag 0x07, plus a field for the level offset.

That also solves the driver_data problem: it holds a pointer here, and
it is NULL for a device bound through new_id. The PRO X3 patch stores an
index and checks it in probe.

Some more points:

- Could you add the raw frames to the commit message: the request, and
  the replies while discharging, charging and full? I would like to see
  bytes 11 and 12 at a level where they differ. On the PRO X 2 the two
  bytes were equal in all the frames I captured.

- The byte after the header looks like the length of the payload: 0x0b
  in a battery reply, 0x05 in a power frame, 0x08 in the PRO X 2 and
  PRO X3 requests. Your request has 0x0b there with 8 bytes of payload.
  Does the headset also answer with 0x08?

- State 0x03 now reports full on the PRO X 2 too, while the commit
  message describes its handling as unchanged. I have not seen that
  state on the PRO X 2. Please make it a separate patch, or mention it
  in the commit message.

- Please list the G325 in the Kconfig help text.

- The note about the AI assistant is below the "---" line, so it is
  dropped when the patch is applied. Please move it to the commit
  message, see Documentation/process/generated-content.rst.

[1] https://lore.kernel.org/linux-input/20261224-pro-x3-v2-1-be4bc7b52ed8@neys.be/

Thanks,
Méven
