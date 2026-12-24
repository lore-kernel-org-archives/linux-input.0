Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.108
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798073956;
	b=N1JLde72JZp9jsGNLenAFixZ5Jbs3Qoy37msmbaey0B0OS3lGnSe7ic0y22Ei+M4xr0y
	 jspV7yWiqPXnL8ss0821UgUi4MBC8NE4XaLHVnASEWqBIlP4oM5vq3DXIdTHfCieUKOlf
	 2+xf3TMJ8/+ppBl6QeFSSNnleYzdFMRBnvCwNbgsfCE3atyIYk092SdXUNc3Zqp2J+EJx
	 NWGo/iKchG6yeEFcAZs9chRKEDSPIUHUwtWq0ar5PuxjiGNbRX8wS48QhR/EYh0tmUVkl
	 3fY/YuoODkd/Y/BuXizexicc4GRwnLDyQARu/Fv7pETq3rL8Z8KeEEMxpkXBKT2oegg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798073956;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=hinc325SFFlMVS4BOXgy1lotAu+sHjoi+et3WcOX/Dk=;
	b=plfXzSzHKMC30RH5NbUIq8RoGuOKD+0vFL6kqdvX05fQ1IohXn4zKeGM5QjUG/hprtbr
	 k7sgA0gzTTen4TeEoaizoN5rst2CPBQDESEkSCI6UaKekpCDTiStYAr5kKX8Codic/yyH
	 CdpVrSTIeFHIwwr1UtRG+NKtjmutX/1+chtg8vb9nYkWe6rOcMXEmYXEfjP6v4Zz7pyB3
	 x+G0IfT2D7vWjn2fOVJ2lDs5Tewpq2yxDHTPPigZXHR65YqMC0b2jQuMDGpnE/JCr9WHb
	 F/r9lISrbw3Va53oTKYnGp469fQ6fqM9e7ENL7iDghJ0t3zwvy0EiprEWCR9rHfSlCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=Euj26Yli;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.108
Received: from sender6-pp-e108.zoho.com (sender6-pp-e108.zoho.com [165.173.180.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C72606A339;
	Thu, 24 Dec 2026 00:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71C72606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=Euj26Yli
ARC-Seal: i=1; a=rsa-sha256; t=1798073939; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Df6wBWx5DHbGVHxJ15BbPVCzwFzhzIDBbv6ASqJ2MkGafiLYJE97m/tC2Z8epduum4vu4xNqSULbh+j7kx61uyxONfpU0ESek0afI6oWwzIT1d/MFF/1oHsVJZ8ygpPlMM91uRIE25xlVOzz17hcnmgFI1+TNqLUIS+3qXUYPfQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798073939; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=hinc325SFFlMVS4BOXgy1lotAu+sHjoi+et3WcOX/Dk=; 
	b=PZaOFfQKfMPPRd1x6y7nm4xa6nuvjq5QvlRGrxXQOCE77ByeQRmWyuCcoDWtPtv9YeCVtAG2nHwLIM2qGoODmfuICOspKwZ3xf8YRs/5wKgpH25Y9X5/zb6gdeM+h5G/74VKBUdjkKHE7EfGjH/Rk7EqTQUFLHZygbT9cvc9uhY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=Euj26YlizTAOCkaNlHc7qcp/u4x9jMJGYyjUdjjj4VldrmdeiHiN9NDDDOT9pWkDl5GrTOn6feU+R9gZxsSX1D8ciYnCpQ8iSWO4B2OmrMeJLEWCCm+kNnyYcaV5gA8ZT8l4tOEd7gzDp7NBFQJaTvwB+ZM9Az/LiQHrULFbgGc=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=hinc325SFFlMVS4BOXgy1lotAu+sHjoi+et3WcOX/Dk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798073936949680.6948332156073;
	Wed, 23 Dec 2026 16:58:56 -0800 (PST)
From: Brian Mak <brian@bmak.me>
To: Sofia Schneider <sofia@schn.dev>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Stefan Ghetu <stefanghetu9@gmail.com>,
	stefan.ghetu@nxp.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] HID: hp: Request the charging status before the battery level
Date: Wed, 23 Dec 2026 16:58:22 -0800
Message-ID: <20261224005825.1716517-2-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224005825.1716517-1-brian@bmak.me>
References: <20261224005825.1716517-1-brian@bmak.me>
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

The status of the battery is reported as soon as its level is known, but
the charging status is requested after the level. If the headset is
found while it is charging, its battery can first be reported as
discharging or full, until the charging status arrives.

Request the charging status first, so that it usually arrives before
the level.

Fixes: cdda4107e527 ("HID: hp: Add support for HyperX headset devices")
Signed-off-by: Brian Mak <brian@bmak.me>
---
 drivers/hid/hid-hp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/hid-hp.c b/drivers/hid/hid-hp.c
index af0ca30bd080..87f6ab9fd5c2 100644
--- a/drivers/hid/hid-hp.c
+++ b/drivers/hid/hid-hp.c
@@ -143,8 +143,9 @@ static void hp_headset_poll_work(struct work_struct *work)
 		container_of(work, struct hp_headset_device, poll_work.work);
 
 	hp_headset_send_command(drvdata, HYPERX_CMD_GET_CONNECTED);
-	hp_headset_send_command(drvdata, HYPERX_CMD_GET_BATTERY);
+	/* The level makes the status known, so request it last */
 	hp_headset_send_command(drvdata, HYPERX_CMD_GET_CHARGING);
+	hp_headset_send_command(drvdata, HYPERX_CMD_GET_BATTERY);
 
 	schedule_delayed_work(&drvdata->poll_work, msecs_to_jiffies(HYPERX_POLL_INTERVAL_MS));
 }
-- 
2.56.1

