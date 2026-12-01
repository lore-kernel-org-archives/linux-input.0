Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143770;
	b=qym/wcgriR4EAE/XQIHJ6uuIji14j7yW/btEsDO045QGHXCI2IvVWPA2k5psBilvWIcq
	 5QYm9kMV7xIkwdSNezGoZ9sEf5ChOj0WE5wfTu0+D4OWZEggB0z0kXugFT0o8y+WLM3ev
	 3Ui6o9zEp/zDysI6hZKQ8NrZvjlXk4cQy4GdSg/naVHrisWwJbrMV8yHpd2z3yCj2uKEW
	 nxaR2Wudx1TtbZQkgOzi5Is1il8whsL9kOfonMd6CyIFBd4IfLvTTbFJqik4G9qwB+hts
	 xn71zoT1BtS53cbFJ6KGAkdXVUhyhcgeSxRzRb17kq0saSIwK0HSInwHfTmJHgEbGPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Upxo/3aA2uj7L/wuC6IYE5tdSiNMOSMD6vVBgQt9sqI=;
	b=gOuSqPpgKzXOd6JwwmSA0GVJtorNJcJA0/w2VKN69uPn2mVcVYvXOvQ2IJ6o7CAhH1YQ
	 OX3yXV/yLMLSnT8zIkxukVUcK9WCS0ZyUcYivUh5U87rpoVzaizD2fUUevI6A9whMfLFT
	 KGK5q2YbdtT7NuByurs9xZvnhMa1L8ZFj5qCNSjlvdPce63sMFYsxreUTSvz3eDUBJvhq
	 ntOCufSQFOpv3q5kj0tMTFZEw0aK7wq/qjTLd4spZLpGH7PwoKysssR2gCE7NgEI44Ylq
	 gzBGkkdNgzEAhpj4THY4asLdI8DclZt22tMddOjQSGM7DYbbgO1OSqiHHPhmRe0YIbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kenhou.net;
	spf=none smtp.mailfrom=kenhou.net;
	dkim=pass header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pn5SgCb+;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08344606A31A
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 16:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08344606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kenhou.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=kenhou.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pn5SgCb+
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386c337edfeso1428787eec.1
        for <linux-input@vger.kernel.org>; Tue, 01 Dec 2026 08:49:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kenhou-net.20260707.gappssmtp.com; s=20260707; t=1796143769; x=1796748569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Upxo/3aA2uj7L/wuC6IYE5tdSiNMOSMD6vVBgQt9sqI=;
        b=pn5SgCb+50hpHj2G5M2iJqi0qVrBQzK9wmJOIVOchgkUx8cSQ6Qni+biZvfnxxRMIh
         SdZLPU0XaUBtI6jLkZjLP26/gWq6ZWrhTZeUAw8H3cM5rRVXwtRqtPtQUm8baUV2Uo6+
         o5ViLp8Bn7wyNPycFCkonkuevf2ytzZYDoHV39UDtyM43WG8usX1lAlrwumPVavegZiy
         lNAv4Gi4gl8x/sIdPD1Y7QlEm4b7YfjMZS1Jij/1uOyp2HUbhFZsCnbCDuZPOAV93K01
         SNSqEoLGcJS38oHqxr6QFStpVnDtlUek9C+YnVI2uai+2gN8ABeDuSg0D74IdGE9oKDo
         9kaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143769; x=1796748569;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Upxo/3aA2uj7L/wuC6IYE5tdSiNMOSMD6vVBgQt9sqI=;
        b=FSWcTT0t+nCvzTMdQHiP6dpnAotpTnmuwFPPTwuEbv0cNbr3L0vLdiODs0mYCN3Dn2
         6QXvllIQ7Z71EbEkerJGJvNYu5RV69Cp9vjIGRQFGq7j9E1qQnqJRqo4HxHqPLIoBMsy
         M4fooqLj85diElXwPWHpzRIqODXEJeINmAn1rUeuMuSCGUk3RSSDAQzHZ8MsWbNi/UKA
         JjAgN+wMvmDMu7Z31NCl6Shhs1Vy9KD6pBkOAoGpDrLGk87IYwJipJgILdq7HpptgBbD
         rXJNRUrkXLZtoyV6GWC0JqbatPKGh1URfGXCXbaKfz8ZPYOED4cOCAfBRMvTHdIWXGMr
         5Mmg==
X-Forwarded-Encrypted: i=1; AL+hErFvxU0yjInAJJ4SswlOkoui0OwuaUi40eJ00WBNwX/y7Y/BLrGk2PTrRx4SFv74LZSmvL7cgqTBsiuuew==@vger.kernel.org
X-Gm-Message-State: APuU4Z8HerAqu+lNicBf58wimpiG0LW2j2QomF8ItG8SV+FFE6ifeBcs
	q8lcqFiaHML0kLgNDhd/vl7bzIDQ0FHGE/uGcq9Jgh/1yQNYaygALzByz2HdlwnbIz0=
X-Gm-Gg: AZFdTZfxbhGiYALNRJsBK1/Aw60O42TsniRGDV2DQTx7kynsj27xYgb2pjiHwrwLFfx
	SHCL8eVGKwCIvjA7jNJKEIegHTaoexgClL2y9docVsx5aHUlvuPqE8hMfsZhej6kMFf11UBIv2m
	tO5SpscfjClCIkWb7Q0CHEISlvWwt3fZL0SgO4wSZgVIxJgxRMaymKLj0jdDvWFmkbTNZ2/Yhwq
	dtBcJmboeZ6Zo08sBbepr/8IN6XyfKaugRdv0aFMJw5ix9NaUEFoqLzf03IEfzTVX6O1hWhXCS6
	82Qaa+zaGD2ElCdyiKpJxTznWSA7F3Rxpeuqv5Fs2RP2QC69skQltDWnC/nHdpi5OizZ9mKpHl6
	QjQgH2svTcdg8JembKCoFeaznkF3RwBshqJiB10lmUZ5EWUQe9PW0mmOgUYhhclBvJCGvH1EgTp
	F2CcvMxKY2hqiH1umlKOos5aS7RCXsObRl/Nc9ZekNOz5QRTnqMd0lXsqODxkoalyp38nngBM23
	StAyDUc7dg0GKgcISppgMg/u4AQ9Z9lBVoY6SmRpHLXD2k7U8XGW+kQEW+ci95KNjyCfR0LSzNl
	jjvoIhHdi1bZgVUUjYgxeGHOL67/8MR9jN1mAOtRcWe/Yj3Qm7p910E6wlgXAtPiZUq0dGnlDXG
	XmFhioWUd5hWZinc4Y+SXNSoShRoH8MztytdyabMm3M7xr68ucyRFvv9ZLg==
X-Received: by 2002:a05:7301:1a08:b0:386:a698:6755 with SMTP id 5a478bee46e88-386a69868cbmr45598935eec.0.1796143768995;
        Tue, 01 Dec 2026 08:49:28 -0800 (PST)
Received: from kenhou-claw.tailf09bb7.ts.net ([2400:4051:e0c3:e700:b2d2:93a3:a450:45ae])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71798780eec.17.2026.12.01.08.49.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:49:28 -0800 (PST)
From: Kenhou Iijima <kenhou@kenhou.net>
To: "Derek J. Clark" <derekjohn.clark@gmail.com>,
	Ana Veto <green.koala2979@fastmail.com>
Cc: Kenhou Iijima <kenhou@kenhou.net>,
	linux-input@vger.kernel.org,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Subject: Re: [PATCH v5] HID: hid-msi: Send a uevent when the MCU changes the mode by itself
Date: Wed,  2 Dec 2026 01:49:26 +0900
Message-ID: <20261201164926.12921-1-kenhou@kenhou.net>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201012520.2314069-1-derekjohn.clark@gmail.com>
References: <20261117132448.57489-1-green.koala2979@fastmail.com> <20261201012520.2314069-1-derekjohn.clark@gmail.com>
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

Hi Derek, Ana,

Thanks for checking the ordering against my delayed-0x06 fix. In v4 of that
patch, reads (including READ_GAMEPAD_MODE right after SWITCH_MODE) remain
unblocked and leftover 0x06 ACKs are still ignored outside WRITE_PROFILE_DATA,
so the raced-write re-read stays protected when ordered after v4.

One small edge case in the v6 `mode_event_owed` snippet above: I see that
`claw_queue_mode_event()` is called unconditionally on spontaneous 0x27 reports
so unchanged reports still extend the 2100 ms debounce timer (dropping
unchanged expirations via `!mode_event_owed`), while `raced` sets
`mode_event_owed` explicitly. However, in `claw_gamepad_mode_event()`, setting
`drvdata->mode_event_owed = true` on `changed` even when `waiting_cmd ==
CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE` (where no work is queued) leaves
`mode_event_owed` latched after a `cfg_setup_fn` or sysfs read until a later
unchanged spontaneous 0x27 report fires a stale KOBJ_CHANGE 2.1 s later.

Narrowing that check to:

	if (changed && drvdata->waiting_cmd != CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE)
		drvdata->mode_event_owed = true;

preserves both the unchanged-report debounce and the `raced` path without
leaving `mode_event_owed` latched on synchronous reads.

Regards,
Kenhou
