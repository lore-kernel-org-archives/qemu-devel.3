Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20189606A699
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Y81wCSAe;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=eDjtTjj1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaa7S-0007io-Rz; Mon, 07 Dec 2026 09:55:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xaa7R-0007hb-T5
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 09:55:09 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xaa7Q-0004Xu-D2
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 09:55:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796655308;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=3GLzV13dhenFmW3lahu6bgtnz1mW0277gDKd4vgPDpc=;
 b=Y81wCSAej5fx0Cn2fy7Njr3zWccB00LK509fLMgCc4LjD9usTkw7/RfD3siWiBxpczwsu/
 AX34fv/r9TBNnUhYFzpcWWKY0GJ58roSPGC8Cj9W0+vDqGZ3Lfv1wKv6VhxDANMcKDr6AY
 Kjb29GrcxDN4SJeRbmOL5xN+0S6BnrE=
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com
 [74.125.82.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-201-QRe-u2b0OXCYnYVJ_-6jDw-1; Mon, 7 Dec 2026 14:55:02 +0000
X-MC-Unique: QRe-u2b0OXCYnYVJ_-6jDw-1
X-Mimecast-MFC-AGG-ID: QRe-u2b0OXCYnYVJ_-6jDw_1796655301
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-1b5d5ebd4f4so6523104c88.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 06:55:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796655301; x=1797260101; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=3GLzV13dhenFmW3lahu6bgtnz1mW0277gDKd4vgPDpc=;
 b=eDjtTjj15O3Jih3VBRY+JRApN8usVh4yWA6KuoomH1wRfjoZWd8znyeFcS7SYVPbe7
 dCrTfJISyWtx8J6oB3/ptcR8m59+h499dbHxs2kwbrP4vCMrBtyqpKk+YvvnI6wtyM40
 3m4QoKgjkwj5Cg+9pFPwIpAv1rXJOwcYxsDI5bT8VQZqvovmoYvXLrOz9aPMpNqxC5bB
 88lmAvTBra7f7dJ9i1DS8akoI8eAnIRWafeCcYVyMzkKcq5Q3Pb59z3zr9t31t7JyN2y
 o5x5ZdUImJNkVW31HZ2y907iUBer1yYmYyyv7nf7sEeU7Oz2gSYZPXLQnqhxCiam+vW3
 ImPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796655301; x=1797260101;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3GLzV13dhenFmW3lahu6bgtnz1mW0277gDKd4vgPDpc=;
 b=whpZ9hVLGz149OXEr2czKFkIv6yZXxQfQO6MVEHz2cR6dG1AQgEN5Mg9htXUbBGfIi
 40QyIXp34Y49vHEjClldD2AP9uyteGfYZpUF1z92h3EB/BDTSCL69ckTyykSuDvemd+x
 9IWybxMvYqyKJUj78QXAh5mq/hBOXjwBaDYx6Xq+MjlQfxVNEuMedmEq8pBfBywjW7o+
 E+ZDcaPutKE4rsZmZOjiQpzJyPIapMFGOw4pW0nUrydCIqFQtdxtWhAklO3bM4ADpV1+
 asuAvCW8hLMZDm++VY/tQhwmcGtn6I2X2u+xJoymevTz1gJGZYjJkiuYJ1GH6hgD/DDo
 EqmA==
X-Forwarded-Encrypted: i=1;
 AL+hErHWKQisfyJsysOWJgIinYg29nCqTUgnTZn/rHEJ5fZx2Sfww5Ze/KjSz2N5XJ4Q3kG0OCqp/AehBms7@nongnu.org
X-Gm-Message-State: APuU4Z/vLbH2v0IB/n3yNZCWBhqQE/k5PZK+t/HilDZSw8vWuS3UKS8w
 QE9JIbWekqMgFCOIR+1NP3JlbwjmJFd1h8uqaOiVPUNGv1Ybj1cFy3mDQ0YBI+KBjh8DJ4fhO1H
 xZfGeGalAI18IIm0Q5CGp9HCNjg8OnCVto1KxvNi2uvC6NDwE3V2/Rus4
X-Gm-Gg: AZFdTZe8gRIxKacjeRrA3YzKfYEP01TyeTwOrFxAsmIxY1wOSkM8Oi3Kq3wG+scSIJg
 p0uVnqJPSEfryxnUZPlvljn6Ww/BFCMKy3b/PxoeQhwupa0nJTpSkFz69JQsIzupl5Z4Qa9UN4D
 +W0Ok2QL5Z3wkwjll4sNq46EEQGtL54HTe03iz1A3Bp739xz7pOuvTJgG8LbRhQseeODiU0ewhZ
 guNEq0FwNm2On41H2M1PDu31OD59ECBiH2jmCfDtCRlYbQPgMtAiFPrx23hB6TehYrE1GpF5Jdg
 HF1ExjRSdRICOmYxe83Fu+FQXvIINMkpEK/plofvtlmQp1SYZcqWEkYanlixQYH84Nbqw8gfh54
 RX42vLEILZxii548w5ZsMSKBibdAE+niKeZxfH0SdFJusDXElt8L3XmYmoC5TLNBcp70gtywtZB
 rqmbvqSeZA8A==
X-Received: by 2002:a05:701a:845d:10b0:15e:6541:3099 with SMTP id
 a92af1059eb24-1b5d70c485fmr12145180c88.7.1796655301195; 
 Mon, 07 Dec 2026 06:55:01 -0800 (PST)
X-Received: by 2002:a05:701a:845d:10b0:15e:6541:3099 with SMTP id
 a92af1059eb24-1b5d70c485fmr12145136c88.7.1796655300332; 
 Mon, 07 Dec 2026 06:55:00 -0800 (PST)
Received: from ani-lenovo.lan ([106.219.132.228])
 by smtp.googlemail.com with ESMTPSA id
 a92af1059eb24-1b5d642e254sm36750505c88.4.2026.12.07.06.54.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 06:54:59 -0800 (PST)
From: Ani Sinha <anisinha@redhat.com>
To: 
Cc: Ani Sinha <anisinha@redhat.com>, kraxel@redhat.com, bonzini@redhat.com,
 qemu-devel@nongnu.org
Subject: [PATCH 0/3] Fixes for changing cpu state across resets in coco guests
Date: Mon,  7 Dec 2026 20:24:24 +0530
Message-ID: <20261207145431.51847-1-anisinha@redhat.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=anisinha@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.257,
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

One of the patches in this series is cosmetic - it adds a comment to explain a
condition check for sev guests.

The other two patches fixes an issue where the cpu state as was initialized from
the passed IGVM file was not getting pushed into KVM before coco guest reset.

The issue was discovered by Gerd and the fix was also tested by him. I have done
basic testing for both coco and non-coco resets (for non-coco by forcing vmfd change).
Seems no regression was introduced. Please feel free to test further.

CC: kraxel@redhat.com
CC: bonzini@redhat.com
CC: qemu-devel@nongnu.org

Ani Sinha (3):
  sev: cosmetic - add a comment explaining inspection of vm state
  runstate: export guest_state_rebuilt through a function
  igvm: push the new cpu states into kvm after igvm processing for coco
    reset

 backends/igvm-cfg.c       | 33 +++++++++++++++++++++++++++++++++
 include/system/runstate.h |  1 +
 system/runstate.c         |  8 +++++++-
 target/i386/sev.c         | 16 ++++++++++++++++
 4 files changed, 57 insertions(+), 1 deletion(-)

-- 
2.56.0


