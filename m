Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC64606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g5RNgNa1;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=s8c+LMjL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY6WT-0006lS-1B; Mon, 30 Nov 2026 13:54:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xY6WP-0006i1-7W
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:54:41 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xY6WN-0002n9-GZ
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:54:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796064879;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=r6L8mx8EpY8gUNrddI8KwXoFdMMCDv8h7jbJwQLeACk=;
 b=g5RNgNa1Njhwe3tsKFS9ttAzX9eh/HJ4+ouovYvL3GWlxXQAUPSilYRr9cU3T78JZ+kNl4
 1ShCm/kaj+TOiXkdFfls+IgsvCbdVX3thhfdnHuSZQR0vJJ2JcDz20AnHXgIp3JEAS+wYK
 OsLdhuR49Nw66OahN8VF58cB8dDu3po=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-357-hnpCFIIsMLGOGrb9f5sSBA-1; Mon, 30 Nov 2026 18:54:36 +0000
X-MC-Unique: hnpCFIIsMLGOGrb9f5sSBA-1
X-Mimecast-MFC-AGG-ID: hnpCFIIsMLGOGrb9f5sSBA_1796064875
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-48df02b91f9so6537701f8f.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 10:54:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796064875; x=1796669675; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=r6L8mx8EpY8gUNrddI8KwXoFdMMCDv8h7jbJwQLeACk=;
 b=s8c+LMjL0mYIfo+eN3AhBVKr1HsU79JSetV99/KkkYSJ9NLYlh14d85yPCSHfLyHw8
 ojI9lCsqYO0RurP5pbGs/311YaykgAcyUhm2JTFEUei/KBZbOz4f4ogasF88Gv+5Prr6
 kVVqhSBbPiWZ+lC8zCzG1Nc8IbomLxfbbkNGxoZ/Zly5ZQDOCSNgsTUOke/ojmSXOM6S
 eJq8T8BPyd0DJ5Xkl0nkVGeZhlZA4NGwT3DeTqrKuwId0irFihhPMlIxF4egZhenzncY
 iBhV7Q0VMHnyX8wYHhJKtF/wybpD3KchsMiAW9Z2zQmgszf3n6og0nOTacerwsHX6nzY
 JKTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796064875; x=1796669675;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=r6L8mx8EpY8gUNrddI8KwXoFdMMCDv8h7jbJwQLeACk=;
 b=Sds/uEPXjxm3h2/0ppuY+53KkLe0QIa5/U/8i4YzMHUnlNgEqS9GRXqXZnNshSTwO5
 HppmsBdwxLfisS910VarlHEVuLo2A8SNnPnZfGsFS2nv2gTj5Kn5a8Pglo4fzGYuhAye
 tn0gMntU0Z/YBmnG2PaEfOJ9DUGqUzeSkMg/iYdWZbfblbsHtQhbZw87oky2UKz6fMgV
 u95BCv8mONZbKJEoz2anHoIv9PgQTN4Iluv0fnrp0Kb0DZBVzz0HHam0HmgtnGDpOR3d
 V/C2NQUsjsCBUDOZQR/ayHA5rGo89aKQ+kUx6H2erBeZpK5O/4dC7LWbUhrWsmhZjE5V
 0eTA==
X-Gm-Message-State: APuU4Z+kq1oV+YFcnqLG12osLfFTA4CBbV5/fbW3A68d2kiZng9Zbn/A
 jJDMZDAYdMROEBuVd1ds/NkiEvBPyISUFriFVru/ERVvbwxUkgDg7PDCYamv56sHkZa3Ll6QJfN
 lzFsKH2CtqadIj1DV+xYjCZzx0T8svOT/HmWQajARz38rsHlMYrf6s8bt
X-Gm-Gg: AZFdTZcoG2Y7djuXifBoWzfi/6DRA2xItHkYwLrBMF+JDEpgtwWuvP9e6pTlsmLX8nS
 Ag9NdgGjCM5iuJbnYstGBune9jkqf3nrBObUKzi6q2oRQWNJeJcw5eoe8B6H/Ol9H6hHMMryls0
 w3VvxwunLGGDlOW3J5WQofjx3/58U3o3n5nHRxlm2bI7YVfQlH4NUv/GWXUSBbV2dCzrp8y2VjC
 y70TNRfr98VGmzkE/KJgBggkxypecXZJy+oAX6urCPCIiTXzoVctnnMcWwLZsGptzrPABknEmpK
 qVGn3mKKGO7Cy5Qn7Z2/fzalVPkbUCgieLEmu2fdQk0BT/fXY7miW7VB1Z2gXF4b6LI+RgiXQtm
 RikP/EgaGHTl24gJYN17l8rQz0/tM6+cWa1KH9t/BolK3ZW5+0cIwCB0t/S0jirKl3jgSaDfBlf
 w34uP3T0YlOBfa1A==
X-Received: by 2002:a05:600c:4585:b0:4a1:c6f5:2450 with SMTP id
 5b1f17b1804b1-4bb8881b8e4mr717016105e9.17.1796064875241; 
 Mon, 30 Nov 2026 10:54:35 -0800 (PST)
X-Received: by 2002:a05:600c:4585:b0:4a1:c6f5:2450 with SMTP id
 5b1f17b1804b1-4bb8881b8e4mr717015695e9.17.1796064874835; 
 Mon, 30 Nov 2026 10:54:34 -0800 (PST)
Received: from ?IPV6:2a01:e0a:1292:d530:adab:2c08:97de:c619?
 ([2a01:e0a:1292:d530:adab:2c08:97de:c619])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbab390cf5sm520923015e9.7.2026.11.30.10.54.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 10:54:34 -0800 (PST)
Message-ID: <ecbe7932-62de-4f8b-944c-bff3e905bf49@redhat.com>
Date: Mon, 30 Nov 2026 19:54:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/5] Fix build with clang 23
To: Peter Xu <peterx@redhat.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Zhao Liu <zhao1.liu@intel.com>
References: <20261130125615.728947-1-clg@redhat.com>
 <1407d0e4-8cab-4df2-bc47-c9e94adfe990@redhat.com>
 <aw3CYnlGDp_oMIyq@zhexu-thinkpadt14gen5.rmtcaon.csb>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <aw3CYnlGDp_oMIyq@zhexu-thinkpadt14gen5.rmtcaon.csb>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 19:37, Peter Xu wrote:
> On Mon, Nov 30, 2026 at 03:39:43PM +0100, Cédric Le Goater wrote:
>> Drat. I thought I was done :/
> 
> :-(
> 
>> This needs to be fully addressed, so not for QEMU 11.2.
> 
> For the existing five, feel free to take,
> 
> Reviewed-by: Peter Xu <peterx@redhat.com>

ok then, I will send these with a few other VFIO patches tomorrow.
It's good to take anyhow.

Thanks,

C.

