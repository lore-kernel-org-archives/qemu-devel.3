Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B77C8606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XXibiwXk;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=f257sziH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ6Ix-0001RB-9B; Thu, 03 Dec 2026 07:52:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xZ6Iv-0001NN-7b
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 07:52:53 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xZ6It-0002JA-8f
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 07:52:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796302369;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=2qapqlV7X+jKrY07z8HpauzvpFgyKe7jUquN4IM3aQ4=;
 b=XXibiwXkRKqvz5n4Vd+jUdGY6ZC0LgQ1DVUgIqvCte0zcW1QIBF3HmkFldJ4sxBD9kt4Ef
 +RMeYXokPEqL3uEfqToYR3R1E3wXFWgEWYyjXohyr7XSwCj7fUeYOBsEFInGWCrAh8RRDH
 BGMyQZHMHGKpBlq1ljZNWFTI5eOM//0=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-316-MPGLgwo5MWiWqlrEk9TpaQ-1; Thu, 3 Dec 2026 12:52:47 +0000
X-MC-Unique: MPGLgwo5MWiWqlrEk9TpaQ-1
X-Mimecast-MFC-AGG-ID: MPGLgwo5MWiWqlrEk9TpaQ_1796302367
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4a1f03f2e8aso127265525e9.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 04:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796302366; x=1796907166; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=2qapqlV7X+jKrY07z8HpauzvpFgyKe7jUquN4IM3aQ4=;
 b=f257sziH/eNdaz/KLIzEVEKj//dhRtbT5uKRon2r3aWCdJHFsCNjuBMJWF2txp8R8Q
 wT/bwCw+BjEpE6MoNWei8LVjClqlthBquZEGjUN3GAK+iPwT8s98ywzinfSB6mtBWyRB
 K1VuWhVOkC9QGeyBLt7yZAyWPEd4mptCDKkGCrt+ffOsz0+DhaP7lrsbuGJeT3N4KXfu
 hbrzKBwfm+jUpwNIP5Wy3Qv5OpnEAb7FedHSLjOf7yBOs4xxhkqI5gME0tuqDcWJeNUw
 7HL+m7nut2weN/a1NO1/LPq7OvRXsIVGXHxsx6mDKAc4iPGWsid0k00qVY9/tv7iRpP/
 djtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796302366; x=1796907166;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2qapqlV7X+jKrY07z8HpauzvpFgyKe7jUquN4IM3aQ4=;
 b=10zGXoKse+7mkaoAPlh9avzr7ofUEy+SaUnUNHxAr7m+sDCr399nHR5gBY+jRhih5H
 3lLuDMvYjFZ4n8YQ0WLU6bFGQnaDLsUoiJbyR8t1KeX57pfLxyIHBOkrCFAxd8MkT+AT
 EQ6v/Ib4ZdbAJenBPPoOm7trllpp2bpsnPCmeeT8Sq8fGyu9GxnAk2n4LOCboBwrUrXl
 jYcA1bBZvEAByYadS9+fBoiMVUHnYxC3uGFxU+EO3rmu850KGsvL5Xdy2Nr1QzNRXy/4
 hb7gqC3GgKyzWS4e2TY+JzDkaZUBnCSIhINAOFgr2ddH7i46Eoj4bvBPZA31qaiCxsgx
 Y8TA==
X-Forwarded-Encrypted: i=1;
 AL+hErFZAITbJEoPhqNSEZiqUwJ1Krw27EWpRgpy3kWDBTq8WHJEloFl1oLjV9yQijKRDklWDfkC4tLDLsgW@nongnu.org
X-Gm-Message-State: APuU4Z8Rv5KVL8tepn/6i8bJ/iyf0QubOTEMuDIX88FnjJ6rl/BX4k0R
 ODgy+TH0Laoi74RFPFz85zU4aHYe/Mrgi6ZeNsR+3h8FxnDzs6/mLSvj8lVz7OlC3BdLRyaGk7J
 uUJhGYenvh7r0oVZ/gn0bt06NRPjndGXnR9EQZaxHtAg1ZsPuvSSTEbWb
X-Gm-Gg: AZFdTZcX62QSnv47O0iaoFEmCi9xKM0aYo3Ehr4S9Ng8FKF35LFkY/e1k0Wz5V9zvpd
 6/iLBzJZ7cN6byycxQahWsBTTLds2LndhZXIc51TVXwDNQndj21G+r+7Z6aPDY5sFHeNONqelP/
 Dbu11Ungn3F1rWQuTTIF4wA8xFJQIBdeppAZ1oRS3tdfx+SHhVu1It4NUpjPG65d0IXbM6YxqoH
 WVaI+oPJqRFVBTCadqXZrvYwQuK7gwaoJrE/HoKiOAF8v61quhN8tKu2F09pY2ibJUVay0pO8W3
 +AnHOgL48lQAfeywCNBfHXqawC2oqsZY9/lZJv0myTqmly7YTKgY0quqcC3BfGHepPJHn49rP8+
 s3/+4gDPBtDFKJBse3iPOZjGwb/36sH5dY+8e0F9lHw0=
X-Received: by 2002:a05:600c:8719:b0:4bb:e402:33ae with SMTP id
 5b1f17b1804b1-4bbe40234eamr29703555e9.16.1796302366668; 
 Thu, 03 Dec 2026 04:52:46 -0800 (PST)
X-Received: by 2002:a05:600c:8719:b0:4bb:e402:33ae with SMTP id
 5b1f17b1804b1-4bbe40234eamr29703205e9.16.1796302366371; 
 Thu, 03 Dec 2026 04:52:46 -0800 (PST)
Received: from [192.168.0.9] ([47.64.113.95]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00792dasm75694505e9.5.2026.12.03.04.52.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 04:52:45 -0800 (PST)
Message-ID: <12509602-0ec9-4222-b36e-8114eba45995@redhat.com>
Date: Thu, 3 Dec 2026 13:52:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] hw/ide/atapi: fix division by zero in cd_read_sector
 after migration
To: "Denis V. Lunev" <den@openvz.org>, qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, John Snow <jsnow@redhat.com>
References: <20261203124931.3371149-1-den@openvz.org>
 <20261203124931.3371149-2-den@openvz.org>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <20261203124931.3371149-2-den@openvz.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.24,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 03.12.26 um 13:49 schrieb Denis V. Lunev:
> From: Denis V. Lunev <den@openvz.org>
> 
> cd_read_sector() divides by cd_sector_size before checking it. After
> migration cd_sector_size is 0, so QEMU dies with SIGFPE. Divide after
> the check.
> 
> Fixes: 12289dc700d9 ("hw/ide/atapi: read the whole elementary transfer asynchronously")
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5087
> Signed-off-by: Denis V. Lunev <den@openvz.org>
> Cc: John Snow <jsnow@redhat.com>
> Cc: Thomas Huth <thuth@redhat.com>
> ---
>   hw/ide/atapi.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/ide/atapi.c b/hw/ide/atapi.c
> index aec20f968d..0c4f0f22c8 100644
> --- a/hw/ide/atapi.c
> +++ b/hw/ide/atapi.c
> @@ -144,13 +144,15 @@ static int cd_read_sector(IDEState *s)
>   {
>       int et = s->elementary_transfer_size;
>       int skip = s->io_buffer_index;
> -    int nsec = DIV_ROUND_UP(skip + et, s->cd_sector_size);
> +    int nsec;
>   
>       if (s->cd_sector_size != 2048 && s->cd_sector_size != 2352) {
>           block_acct_invalid(blk_get_stats(s->blk), BLOCK_ACCT_READ);
>           return -EINVAL;
>       }
>   
> +    nsec = DIV_ROUND_UP(skip + et, s->cd_sector_size);
> +
>       /* a burst is bounded by the byte count limit, so it fits io_buffer */
>       assert(nsec * s->cd_sector_size <= s->io_buffer_total_len);
>   

Reviewed-by: Thomas Huth <thuth@redhat.com>

