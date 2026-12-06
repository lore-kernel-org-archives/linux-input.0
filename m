Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569725;
	b=hvzhDY70PBrYOI2rQ1CaNAE8d/pAt1OYpU6SFJ7qaLOiAqDByTmF72dxxGlobMkr7cGE
	 ZKohasygnRQHDRgHeKb/32z4JglVfCWP5oYadu6HVSDleKZskxcChZJTJghg1vSmVlJNv
	 j1+pZFzHqWjPvl52RRsy3GfX735zcsmwqBxsRaS5MkXEjskLQ6hPt/vT601Tka7VaWj6v
	 ryxF+AwunataQpUvVL2V/UlcmvCoY8XfwL65Q8ze3RPioEePExr6M8tQcUe4MuQPgLX+f
	 4n4u/x/yQg7kIzhjAD7/6JBbzRPnWI3XmUtEpeVYevEPtNLnPml7qUDt12+fZidxOZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/wE8jlz0qDl77cq4wvAjgXBry1vX87SdEnFmrtI5kOk=;
	b=Z9agEkYwWLFGF9hjK/4zPOInP7NgiA9cmFYyMrc6Uqh+TFuT9jcAkQEQGgvG+vo0i0e3
	 vKgur0Alf1ajzV7W2qjzQ97/9zUH1CnyzA94ViRgaGMkz4P2wJVCi76CVpn1VwNZUnHno
	 ZWH+OwA9g+vZi2qQALJz8zU9em7uHT4g8lmJC85TCrVld77hUyquNKFqqZbeLojyCKmj0
	 GKMA/P3PcP/WGcVdHkMpMUAWf627W/Xibs6ThviPYw+QDZJ66e9PXMEurh/hlT4q7t8Z3
	 Zx6+PsPZr52P/X+RLZLxtdjxA/+vcNz/8+wkO6RakdICgmBvraLwFChTymWOJHbrYqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CVGupjZP;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ADC9606A332
	for <linux-input@vger.kernel.org>; Sun,  6 Dec 2026 15:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ADC9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CVGupjZP
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2861155c88.0
        for <linux-input@vger.kernel.org>; Sun, 06 Dec 2026 07:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569724; x=1797174524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/wE8jlz0qDl77cq4wvAjgXBry1vX87SdEnFmrtI5kOk=;
        b=CVGupjZP6PkkifXSi2MrEkYVM/eCVvJrcCoExuET3S1K0qQn6TEDWzX+qn+lPlaupW
         MhwAht8Ux0FCd0ure8KPkkvnryrMklRfmubFi7fBessCl+ypoqPQuK78N3s0r972w4nL
         MMuAnlKhkA8PP2jq+LHDrNrjz1rWYNMxkQudcJWBnMy7NmB6H9YtrFSVNd6S+xezCa/q
         Y+nftR+hN9IzAok/RzGfybIUWgg+uq8Szq/rdefhKuiuAzrL2tlpbzuDzy1tpAVgkpNX
         fd4b1o9cmyLElHsgotDVnV3lIeIyUrs2WryJtm1Y9dmcHs9tQGSFIqw5txxWi07DD8f9
         KMBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569724; x=1797174524;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/wE8jlz0qDl77cq4wvAjgXBry1vX87SdEnFmrtI5kOk=;
        b=jKnLT01D+x46oF/+wUUSoUy1mhyBrn0I5hl6TXArzvCZXiqGajS2TehiFw0eM16GtX
         ISy450Oyf/uG+TM8gMpUEMriv1fPkbNxZ1+oJ3m9VE4Pk8LHcnIaN0sqLiYKtjSkYBP+
         bEyv/6gufG+WPcfLJ58tMnCCx9a7u48s5yiP9uFlqTIqzNiK3DBHEiuEz6Iw7imXkeej
         Aibbx4S/HklFZK2hg17mUXQhIXW69/X4WBPOtLdyufya2mNo1GYoI+q/KGTvebaECeAs
         bpyHWiSdLghjZ7QnnCmofeDUX3AgVn9YeeVVbnFVXIInZxK68Ub4Pqyq7IVTF7zBdKMZ
         vmvw==
X-Forwarded-Encrypted: i=1; AL+hErFulvtW6neY63yGzLRVawDnDLX3/Wy61jz4sDJMENx+pYcMigyCH9eOJoXzM5WTLWsoVGZcaaClKbOK2w==@vger.kernel.org
X-Gm-Message-State: APuU4Z8nExg5wPKkz39DBlTDiMGF0p2HFZRWA2hOHXY+c3gWy/NURSOq
	Jv+gBc74W18AjTFTISmDcMiWXbivbi1AeYEOnX5Qp/kuaSGqZ0GsHSO6
X-Gm-Gg: AZFdTZc3WFNVCRBTGW9voOc+8aH6jzoB1sss+FWAl7ZF7M7amYtp3mw+7rWsEZ/R7k9
	9ReK2r/vYF68PlHnqLf+Fy8PJqQ+giheaQfhSc0g86eftq131yA1oX0fg6pJyJjwMzeM7LwrPsJ
	YUrAK4A7Hm7jniGN1o+LfUJ71XQqGUG/4K1MPE5372qakVM56wZmXaRcvNpzP7wXlTJTBwaZytX
	zGnys08rq4IcyKakf7mzENDUMjwffgfMyT+xMtuJ0V5dpqxyfe8Jss4WzWT+Ib2SPPCdFwFBUc7
	3AFLgEVYeiNQmgsgy1pDefoB+GoCeuD+D9OkRhrtux/xHokPLZwSjUBO5CxY8nfVafThePekgIc
	xmoxWcoQR9O1syXRTGEARVqw1OUZ1ETUyZEKQB+XnF9IY3auYQZTWZzR+rA3otaAI6pBGoqPZ21
	WqWrYnivfGj7G3MdrXV9/K5rERPK4LBEGe49VEMOzNDCoGMUIOW3LtpM4srClgmnbhwDhthAItH
	a+IDKeLAAbiEzX5UKzrycNX3YsjRmQNFdjIhB2Agi+Z6AENSM/wflEAekkeAG/P5WXz4JP9+2dL
	n4iG9q7y41TlwQDT5R38wYfw2gq1lvT/0SlJds6vXrLz5wn5oRZsTILs4s8P+e/dWxoj0l7PWSq
	ubvdP+S6GzXy3HWGe5OiMHBimRDHJ4O38DwlxEVmWr9uL9pn1lvTsobMlZpIF5+t9uZbTBBNSZr
	8DNg==
X-Received: by 2002:a05:701b:4589:b0:1b5:9075:232d with SMTP id a92af1059eb24-1b5d7114b45mr7521092c88.29.1796569724350;
        Sun, 06 Dec 2026 07:08:44 -0800 (PST)
Received: from bass-virtual-machine.. ([23.154.84.147])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm26598298c88.9.2026.12.06.07.08.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:08:43 -0800 (PST)
From: Gui-Dong Han <hanguidong02@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Gui-Dong Han <hanguidong02@gmail.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jia-Ju Bai <baijiaju1990@gmail.com>
Subject: [PATCH v2 1/2] Input: cyapa - resume asynchronously on wake events
Date: Sun,  6 Dec 2026 23:08:35 +0800
Message-Id: <20261206150836.1589315-2-hanguidong02@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206150836.1589315-1-hanguidong02@gmail.com>
References: <20261206150836.1589315-1-hanguidong02@gmail.com>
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

During Gen5 runtime suspend and resume, cyapa_gen5_set_power_mode()
polls the PIP output queue via cyapa_empty_pip_output_data() and passes
events to cyapa_pip_event_process(). On a wake event,
pm_runtime_get_sync() waits for the device's own in-progress runtime PM
callback to finish:

  PM core sets RPM_SUSPENDING
    cyapa_runtime_suspend()
      cyapa_gen5_set_power_mode(..., CYAPA_PM_RUNTIME_SUSPEND)
        cyapa_gen5_change_power_state()
          cyapa_i2c_pip_cmd_irq_sync()
            cyapa_do_i2c_pip_cmd_polling()
              cyapa_empty_pip_output_data()
                cyapa_pip_event_process() [wake event]
                  pm_runtime_get_sync()
                    -> waits for RPM_SUSPENDING to end

The same self-wait applies to cyapa_runtime_resume() under RPM_RESUMING.

Switch to pm_runtime_get() and pm_runtime_put_autosuspend() so wake
events request a resume asynchronously without blocking the running PM
callback. Normal interrupts still run synchronous runtime PM in
cyapa_irq().

Fixes: 3cd47869431d ("Input: cyapa - fix for losing events during device power transitions")
Signed-off-by: Gui-Dong Han <hanguidong02@gmail.com>
---
 drivers/input/mouse/cyapa_gen5.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/input/mouse/cyapa_gen5.c b/drivers/input/mouse/cyapa_gen5.c
index 59f6e97d5482..512db6cd4e85 100644
--- a/drivers/input/mouse/cyapa_gen5.c
+++ b/drivers/input/mouse/cyapa_gen5.c
@@ -2832,8 +2832,8 @@ static int cyapa_pip_event_process(struct cyapa *cyapa,
 		 * The time is used to execute device runtime resume
 		 * process.
 		 */
-		pm_runtime_get_sync(dev);
-		pm_runtime_put_sync_autosuspend(dev);
+		pm_runtime_get(dev);
+		pm_runtime_put_autosuspend(dev);
 		return 0;
 	} else if (report_id != PIP_TOUCH_REPORT_ID &&
 			report_id != PIP_BTN_REPORT_ID &&
-- 
2.34.1

