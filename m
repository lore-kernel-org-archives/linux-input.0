Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377803;
	b=3s5qcxdNG/u4pLllByWhGvwRAZLguau8Fg6gvkX+3GoBoKCTWmTzm5zopd4LlLkGvEJH
	 UaO9+L27UqhXAHjmRPiJlpKFS7Ck/a1tP+8oSKIRuHJSmOa+zlM85QQNy/jNGvycYz8ek
	 uMtC9a8lLDW+YU2RiS2N4yotID9npgdpqXK4d88YxsTpUpfJRq0hmaVryu3C1UBM3zpNu
	 FPvvTurWiVMrHienZ6s2Y9BEi2PUBjK9HY1LwhrSrJPCY/wd42F1AhPq5vU0uRAewSNGf
	 dpJOiVxWucL+Xycsi4uChM4eP36NJJYgnxjOK1gb8ldobIJAKzpbm5FgP/A3vPXy9NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+o4mXzk5de4Z0N6oSQZBkiWb1gUPAeqo3xhGW46NV7M=;
	b=gY7onY0xodHNplwPNZfMyJRPtB62NxS1SSw/OjDIARb1ijVuGzNM1mefRI3sK94Zw/g+
	 t+34TydZ8uBkpEhZxUUycMkwQitOcFikcdvKQKFSiUm/VTnM1Y/RFQFDh08Qn+5TcRaKP
	 Vzluah+sdJRa0j5CALREuB8/89A/y3FWXn57nPZKq+PWaLv02gEM9Aw2Df/8WO6ZDjv+N
	 kKGtGqFG9e4OhgnZOQXpvSDtgSDd6uj0QrzGbCngQRbfAYZF3ar+xcc6UdbhtL8nztAv1
	 Wdj5rX/Dr8fOy4RIBnjvWh5LKqmqvADqhp9IhBVRBDSXhoyfH1Oj21MLMV9ncXk+9lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XG3lHh7G;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E42606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 23:36:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05E42606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XG3lHh7G
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1929096c88.1
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 15:36:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377802; x=1797982602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+o4mXzk5de4Z0N6oSQZBkiWb1gUPAeqo3xhGW46NV7M=;
        b=XG3lHh7GoxdLOSK72jnujF26eNIC15QtVcFEy2nnv0QtoUPg6zwKmf5MnIyb6yBI+k
         rBjZgg2sKqYzodEiGYqk5dtwGihH6o1ZAiKP81S7Q2wvvYflkpwo3AvMk5WUFJJ1MHcR
         RiaW4AbVyqIlTj4MdUvBy00LpJFk3A2HfKpYJlRPTEoEPtGPXPPuXS8Rh2unN3/4xRCe
         pLa7uIi4cTKfTTOqoaPq2YDmT+i9+wnLkWjOCM59baeit4RvBaSmrjkhXgLlHq0aad5c
         AmkqKERkupWuni2YSnKvakYM4ci9S/CiQ4OP6zbCewWC2M4cWQbD2kjM9fhu2fzI8eTO
         qqIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377802; x=1797982602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+o4mXzk5de4Z0N6oSQZBkiWb1gUPAeqo3xhGW46NV7M=;
        b=i/VQj2uhYbIIA0ZVN9sZZfYydgipHGTIdD31f5TfFeqxepKxknTaB/b4hD8+qXiZyP
         niYBk4inhQJ6LUopvedyhlPJctoJ7VVfQ9q4113tJUFVSW2Sxjoy7J9qSAa75ql4B5XO
         mOBCAsTE8SQ6tb56iq9v30c9IwITkOD5984Bz2h8AmycsCbDVmy4LNRdRd1/9rNUWDbQ
         +WVZDT7lU+eUcs0+f0HhyiM6IajSDhG3gjd7fHjh3yAZBVPwUn66MFreoBBMXp0mKmoz
         Ecg4NeihF1m3eff2g+35iEn7qK+y7BOOtjco6PFWrtstwthHD2gDOFbiagS7SUY9sxI/
         5wxA==
X-Gm-Message-State: AB4q+uHFNBxXdSjgu2Id9fUyhGHLrzpwsfjoGRzLMTSmei0mfBPhxRXB
	SnjFTETKVKeL9Xf4aGIZV7qDoTTYNjoZ2rl5sGBsDED310LOFcvA8Quhuu4Q0mNZ
X-Gm-Gg: AZFdTZerx+svR+zm7Mv5LbSOaelvy3ogu5spMQSy5GCLFUoj1aeKv9tONAO711yjDiM
	nF4Bd7h7dAOFkWASZ1tr/DRslE+D2UQCiNZOEnV/AzMCbDpL5RUW6t4ETOyOFI28QWifZ52QA5i
	t0Kqy3B/KO6u1ewK4MRXQUOJAN5jvBtCiPOj6F/ZpFb7Ir5H+cLOYwXRD02SHrHS0X0M+feGCo3
	/rKiHyAEYyLnzjJt/ANq932DPrDoVsFqPQkqY+hNO6KihNN8j2IyuflwxrZkPgybvHKJWRCVcoN
	wmYmd+hA1EMrF+vkboC2vXFFNyHqrCYfO0cQwniOb9gHMY/bjJyND8PiGJlb21Jl4tJffuc+sf1
	43Ce+f5kRCw8vGGvYQ5As0HJg8vcni/tWZLgAWN0yJz1/RRAYigG0lJ4G+cYcVecWMrueyWg5aP
	Drk4sGC9IFcHbwDYmlBGppaNyFxUPLmQ9MYRO84oZALra6KJ21YJB9Te5esWFq18MINTQfvF7Rw
	1TrpNMi/MskGDQKxFKupwCuhWpvcGyY3tEUX4Ai1kzDY3sRebuYNc6iiz8P6o5wS8Cg9r+vYKE0
	Sd3A+vyIpR5A0ZepfOxNSP5RK1gblMsgA6SMEAtk/BOjVKn08NhC5+Wd5a6xsM258nu1bggzpm4
	rjsJlQrAIVQ6crEvZQl82HY5671DeBg==
X-Received: by 2002:a05:7300:5b95:b0:386:c4bd:7ff0 with SMTP id 5a478bee46e88-38a576588c9mr285735eec.13.1797377801384;
        Tue, 15 Dec 2026 15:36:41 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm7088865c88.11.2026.12.15.15.36.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:36:41 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v2 3/6] HID: hid-lenovo-go-s: Keep cfg_setup re-queueable across suspend
Date: Tue, 15 Dec 2026 15:36:31 -0800
Message-ID: <20261215233634.1433248-4-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
References: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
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

hid_gos_cfg_suspend() calls disable_delayed_work_sync() on gos_cfg_setup,
and the driver never re-enables it. Every later attempt to queue the
work item fails, so hid_gos_cfg_reset_resume() fails the resume with
-ENODEV when setup had not finished before a suspend, and the
configuration attributes and the RGB LED never come back.

Cancel the work item instead of disabling it. Teardown in
hid_gos_cfg_remove() keeps disable_delayed_work_sync() because that work
item is never queued again.

A re-queued setup can reach the RGB path with the classdev already
registered and the attribute group missing. It would register the
classdev a second time, corrupting the led list and re-initializing
live locks. Unregister the classdev when devm_device_add_group()
fails so the next attempt registers fresh.

Fixes: e69b64d3d75eb10177f75d3d4947e032cb46eeb9 ("HID: hid-lenovo-go-s: Add suspend function and gate access under bool.")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index cbcd3c7622b5..53974522783c 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1606,6 +1606,9 @@ static void cfg_setup(struct work_struct *work)
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
 			"Failed to create RGB configuration attributes: %i\n", ret);
+		/* Roll the classdev back so a re-queued setup registers it fresh. */
+		devm_led_classdev_multicolor_unregister(&drvdata->hdev->dev,
+							&drvdata->led_mc);
 		goto update_kobjects;
 	}
 
@@ -1800,7 +1803,7 @@ static int hid_gos_cfg_suspend(struct hid_device *hdev)
 	if (!drvdata)
 		return -ENODEV;
 
-	disable_delayed_work_sync(&drvdata->gos_cfg_setup);
+	cancel_delayed_work_sync(&drvdata->gos_cfg_setup);
 
 	return 0;
 }
-- 
2.56.1

