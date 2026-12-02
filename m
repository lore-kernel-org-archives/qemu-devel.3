Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71DE9606A32D
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOmgRh5J
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYi7A-00040K-Bt; Wed, 02 Dec 2026 06:03:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYi75-0003zY-Qp
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 06:03:03 -0500
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYi74-00038l-B4
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 06:03:03 -0500
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8b2f59de176so9136166b3a.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 03:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796209381; x=1796814181; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=lrLjf8dBRaFfUpy8XbGKpkzFTOiaOf1m8rILfcFBVHU=;
 b=YOmgRh5Jqagq1pZbW0TzTkv3oYEBKTYS5gI+R+u1mcmldxqa4AfDSzilejg/h2Y6HN
 QrlagGMVir5AK3aMXZBLsu2tDI79MPrKZdPr9tbiqIWEZ8OzdOhUNjSlE4o7HnLnArTU
 aQruLPoydAu7ZSghH06+OrXJKbnQFbqfbq+Nzvgw1kPHyqfssGIyJ6KH0gGPniSI6lwJ
 WtWlh1CUH9wcH/ru/871mqIcsO2qjaQH7YPHTSQtyFp+bnmZZmEQ/ACXY3oNc9jevm2b
 G2mpb2//Ixn/Sc31AjH+vpcwxrAhRPe/m2QIsql5+M/+HoIvmPfvsQ50dybuCQ0x75A6
 F9rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796209381; x=1796814181;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=lrLjf8dBRaFfUpy8XbGKpkzFTOiaOf1m8rILfcFBVHU=;
 b=fiXzP8QlCDLyiErXLcbNLL6hmpK0CluLT6AqS9GZB6GyNH4/8ljKSAvDB1+3Bwgab7
 CzzwAoJYjcSS0DKMfvS8vVv2ATUbDlp8vC15dLoDtBeS8nPmSbicMnK4ryQqgie0LhoG
 ZNFFnmJSeYjjbtVwuSkmaAvjQQsCilFXvL9T4Dnk8+U4DNY2x82tQhEAUGaX/fQDKCIn
 0s7RP7jRcPbRwZy6RIxtLhES5QpGdNXlmVCy2BBD7MG/fVAqXMZbHkAP1+Y1CSPWT9Re
 85ubBmMNBEaWGOD2ci8WuGCvkSrLnQGzBLpllk8QbrN1Rakijn9fewHnvAu91yUygrPI
 H4iA==
X-Gm-Message-State: APuU4Z/sG3EWJEnQGbQAaENku4Fse6LKCuJzwFgLPTg/zxYOrq1keFZm
 vBoUuDxMc62kMmWEMf4fOJkUuh09mZ0HYnZnf6fJ3mgG/krpH0paffo2
X-Gm-Gg: AZFdTZej3LOceGL7iXtq2caT3kZo5IM5wLC5JUKdwBNIIKw5gBuLL2usm0GVDxKLD6q
 0+7ze+a+mrPvP+zIMwkOAdPFSOJumxnmmtvG0uTz6E8z4/ta55v3543TEBZj1E5n2tYYzca9B9e
 JNM0qmKsKOLSwkZjc+7JpXY4HfGhgSSpKo9YlX6PBEPnYoq9kAxHsp3hQrMm3MKeQ/Dre4PrmZc
 gx0xyCHJ9Rj7hsnaLDdRD5PsZsFfgMJnfT0R5kDo++wG7IF4QdU/9mlZSIQaHfCuQPJDwfIw8CO
 gQaBh+WwNnmHj5VRrV958lJ2eH98vohE96LuCXst1eBnO5jxE/7k9dXO4LP3Yt5+MNl17x66V/S
 tSZUmXSDsIa5e9nc1ydM/bA6hpkTSSpIGagLWoriKTKp9vgjwmDcfNIoVdlmGvkPx28Hg2NvOOD
 8cfN1vTLTl8mJxuldOEXbbNkseR8SmCXM87ziPOpdoYlvA9o8NGZZMUgywFviM0X/Xd1S1LPo+X
 jmvBZ+E63GzCYtJMUHMvvF6uI8ivBL9FqzFoHdZ5e7K5p601NJr13ZQOokT0qBmu3Xinf1QyMMB
 O6vV4vZq7Mb4wmTHNtyS06hxJ28YN/2BgikMOXU4t43ymWU22vJtUeaeqikD1ef1MIlec+9t5Ar
 d2jSeZSlCI9UloqchTxvmkT02jbUiP+0=
X-Received: by 2002:a05:6a20:a124:b0:3f9:ceaa:90e with SMTP id
 adf61e73a8af0-4014ca44dcfmr48648905637.23.1796209380641; 
 Wed, 02 Dec 2026 03:03:00 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c8707792e8sm22120205b3a.7.2026.12.02.03.02.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 03:03:00 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/2] hw/watchdog: Convert remaining watchdog devices to
 Resettable interface
Date: Wed, 02 Dec 2026 11:02:51 +0000
Message-Id: <20261202-watchdog-resettable-part2-v1-0-aae51558ef35@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwrCQBCE4auEXtuQDDISryIu5lEmLZKE6Y4KI
 Xd31E3Bt6h/I0URKJ2bjQqeojJPFd2hoTSGaQBLribXOt/V4VewNOZ54AKFWYgP8BKKOW5x8r3
 ziP0xU/0vBTd5/9qX69+6xjuSfYO07x+P/BbIfQAAAA==
X-Change-ID: 20261202-watchdog-resettable-part2-0e76926eb94d
To: qemu-devel@nongnu.org
Cc: Halil Pasic <pasic@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 "Collin L. Walling" <walling@linux.ibm.com>, 
 Cornelia Huck <cohuck@redhat.com>, Eric Farman <farman@linux.ibm.com>, 
 Matthew Rosato <mjrosato@linux.ibm.com>, qemu-s390x@nongnu.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::435;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x435.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert the remaining two watchdog devices (wdt_diag288 and wdt_i6300esb)
from the deprecated device_class_set_legacy_reset() API to the Resettable
interface by implementing the hold phase and updating internal reset
calls to device_cold_reset().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (2):
      hw/watchdog/wdt_diag288: Convert to Resettable interface
      hw/watchdog/wdt_i6300esb: Convert to Resettable interface

 hw/watchdog/wdt_diag288.c  | 11 ++++++-----
 hw/watchdog/wdt_i6300esb.c |  9 +++++----
 2 files changed, 11 insertions(+), 9 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261202-watchdog-resettable-part2-0e76926eb94d

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


