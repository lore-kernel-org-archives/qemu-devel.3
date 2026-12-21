Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A03606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ixmcxsxq;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RWDDjTsM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfeaA-0003T9-C5; Mon, 21 Dec 2026 09:41:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <leonardi@redhat.com>)
 id 1xfea9-0003SC-1O
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:41:45 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <leonardi@redhat.com>)
 id 1xfea6-0001pX-S5
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:41:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797864100;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=wFwADCg4A3/Xu6meGfwtfxeo0+JuO9d2Ej3mq4AilHA=;
 b=ixmcxsxqKpZYtFDen9BQkCGVU6v3CUZjvoWDw5yuhl6s6PhCg1IPTe2L+1f/HrgwPnUPx9
 fAz3MsZqFUAZ85xvOGRkhqt1oo0wgWDoUOO0UCNuuXtxzxxP+dISufftqICiuZQQFpNwcj
 zr9GvKP8OrNf0iOoWD5cXDKtqlgVBr8=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-640-llWKlJKAMOKd5wym7MlHMw-1; Mon, 21 Dec 2026 14:41:38 +0000
X-MC-Unique: llWKlJKAMOKd5wym7MlHMw-1
X-Mimecast-MFC-AGG-ID: llWKlJKAMOKd5wym7MlHMw_1797864097
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-4ef3c128956so1019758f8f.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 06:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797864097; x=1798468897; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=wFwADCg4A3/Xu6meGfwtfxeo0+JuO9d2Ej3mq4AilHA=;
 b=RWDDjTsMab8YBriKPBNDj4kB72GAJ+8iQDw4m7/uZw/0/kWxu+2xyBFV1L4SqaFHmZ
 UUl6406+sMtAIXAZt0nWNilQi73hQaVHLPjcQ+Ze2g6HKn3ZYXdtI9061azZZ4Pb2Soy
 MTs+CmOVHol2Dd0KSJMsWz9xFlMwukZSdmQMhqEx4AFc8FCJ6WlYcFglqM3+lno+22eG
 YDHAi4zm6k1Mth/m4awqu8P5oDK0I7AMlUlC60agakuVPXyadYLkC2FBonb15oYaapV5
 /BcU3imZ0OLvXhdS/Ta2CHENkK2uoyCAnybrwpdLT0mdfXntawEaJHZX50OUxkfljf8w
 YIjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797864097; x=1798468897;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=wFwADCg4A3/Xu6meGfwtfxeo0+JuO9d2Ej3mq4AilHA=;
 b=K69NN8Phi2i8mLKzQqnTiE/0cc+V9bNbCd4VjxLTJR987gc6UQfiVTd0xbQGfio7UM
 nCDh8L/6xrFBwCXbi2DhkGcrqC7Z4D3i8OsIMRaTIXGJAXxaQnGdHM97IL38OZrWFJwO
 sXhRHIKLxbWmgQG+vQOIpU+Rd0YehfzXayjdZG7It2V+TJjUKfHKmh+efqNgN4JGZgJ/
 6yPAsw44wuOuSSvnA5Dc9lBQmrqz9cNj90JTJTpb19Uw+5I+jhmDBP01KNiaa9aK9asr
 ORa8atCfvIJM+H9I5oEKLmbqCphnAqYeWkJGJOxiAnSuN4fZ4Awn1iilHqQ+A35OUcoM
 w+fA==
X-Gm-Message-State: AB4q+uFm3hu/9sMQMmQ2hosjVlJ3JP5e+Bgzc3za6E7VlWLtOG5LyqoA
 uesGIti4XBPM+sQJw704R3QyYJZO8Jz++W089z98zRvbzvwhtuU/HHWQVyfyU41Q6NoYA/egZFN
 6Ax0PG8yq+N2qk5+ToYciaWIIDU1kw+B4NQLtcHrGeCsEdy0T9JBAgoSD
X-Gm-Gg: AZFdTZe7NNITD5T3jdvk37359UfCL1vHsvRMyp2YVWNMxb83sMDkK5vC9rmp+7kWsvs
 vcqXvGNaFBcrZmxrmyWlZ6WdcnWHVNG/x1zj5R8EKfSMLwA4PZX7YH4rKjpDZdfUMjVb+rPWCaV
 KuPq75aQjDAKrMu0rTX51/V0t/4wD6dcF6uIZnQjAIcC1vE8V9bKewlda34HRpTNhYSezPJeMA/
 UhOABPN0heUIf1AU2w8eY8ev/3ZJOiPOc01214Ouhs+n+hmcDsNrRv3gZ+R0uWl9Nb1WI5fo1nm
 5+ngmfqjHr73d8Jpu4IbDHjbxjCA8/N0x0q6kKUqSjEcZqU4khLxa3q9dNiX7HgpvncNIv3WfMg
 u3AQ2Q0Kl9n/3YZXBlvyDw7ToIvaZtdPZveXwvnl2eyZKF8TyWV7lHrNOPVx1qiQIZui1ce5cvU
 fupTllvCCFEDTidHCL7x4GrHBWTG+R5owSJt5/4w==
X-Received: by 2002:a5d:584f:0:b0:4ef:eff7:d973 with SMTP id
 ffacd0b85a97d-4efeff7dbb5mr3721677f8f.51.1797864097244; 
 Mon, 21 Dec 2026 06:41:37 -0800 (PST)
X-Received: by 2002:a5d:584f:0:b0:4ef:eff7:d973 with SMTP id
 ffacd0b85a97d-4efeff7dbb5mr3721575f8f.51.1797864096776; 
 Mon, 21 Dec 2026 06:41:36 -0800 (PST)
Received: from lleonard-thinkpadx1carbongen13.rmtit.csb ([176.206.11.90])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efdad7d8bcsm7292055f8f.32.2026.12.21.06.41.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 06:41:36 -0800 (PST)
From: Luigi Leonardi <leonardi@redhat.com>
Subject: [PATCH 0/2] igvm: fix two memory leaks
Date: Mon, 21 Dec 2026 15:41:32 +0100
Message-Id: <20261221-igvm_leaks-v1-0-8602fee567ad@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyND3cz0stz4nNTE7GLdNFNTM5NUI0vL1CQTJaCGgqLUtMwKsGHRsbW
 1ANOG4WBcAAAA
X-Change-ID: 20261221-igvm_leaks-f5564e299eb4
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Gerd Hoffmann <kraxel@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, Ani Sinha <anisinha@redhat.com>, 
 Luigi Leonardi <leonardi@redhat.com>
X-Mailer: b4 0.14.3
Received-SPF: pass client-ip=170.10.133.124; envelope-from=leonardi@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.9,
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An AI analysis of the igvm subsystem reported 2 memory leaks.
This series fixes it.
More details in the individual commits

Signed-off-by: Luigi Leonardi <leonardi@redhat.com>
---
Luigi Leonardi (2):
      igvm: free header data buffers in qigvm_page_attrs_equal()
      igvm: free buffer in error path

 backends/igvm.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)
---
base-commit: efd08ac5564fe63c1ad0a0362dcd3633e6261e0b
change-id: 20261221-igvm_leaks-f5564e299eb4

Best regards,
-- 
Luigi Leonardi <leonardi@redhat.com>


