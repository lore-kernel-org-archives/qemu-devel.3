Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBFBF606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXoNYCMt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYgUk-0001gH-A2; Wed, 02 Dec 2026 04:19:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daoen.zeng@gmail.com>)
 id 1xYgUZ-0001fq-Rk
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:19:13 -0500
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <daoen.zeng@gmail.com>)
 id 1xYgUX-00036Y-Jv
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:19:11 -0500
Received: by mail-dy1-x1329.google.com with SMTP id
 5a478bee46e88-386b8f2f671so7785695eec.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 01:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796203148; x=1796807948; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=M+hTxio6lmdn9h3beFUFqTE/h0ierugstjgvfjE7M4Y=;
 b=rXoNYCMtcqxByZ7sefiVMczskxoVQdcPIzgF93J1ARt5muWIh4I68FRhqyO4VRCGRn
 iAeLOV9nXFAEfdxC0MeVAP2quw5gzWXGxFdSn8qgoOZuUCP2h9/MpE8/GNHQ8FZTP+ct
 hKqMDeOPZQW9gHa9rnhVGBfCrkSbGx3kqZYe/xJlv2wGh3gVl/p+cVbAmgsiG3zC/mts
 bT9LduEl3AwFu6K/Er2JkthFWGH0WS8QBpiTUqxUQYq1tiJnlamINM6Fetq2lz5qaHv3
 bBJOrwtxgTkArEnhyn41/3qPGvm9BctabieZnluzMI+mwdaVVCnwlHhHnpsCE9UbIhFs
 a+sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796203148; x=1796807948;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=M+hTxio6lmdn9h3beFUFqTE/h0ierugstjgvfjE7M4Y=;
 b=HRJLSzRIrrXQLxbRvddxWKgkS5LxJTEkcLL9m7h6XlkkfSDdNSCKnnOx9drGypM9Su
 WXqIe3VHDYLmJdFsYISM+fRaCk8E7K8JjCH425qTynkh0TYsApBUETkfZS+Wn/m8QcPG
 o2w3DBMsD7EEktDOaCoZtiR8YexrH2I87XvcdFP6h4uTVr1hCwg2VWiNy5yKir90gTkK
 zi48J4Ld1JtbeYn6ON6ELetvovQPo3PYvDl1jD1YJ4RWk5cYWtpbJxyXRLoE4a9dg/d2
 26f8bj6bwWqZgTuvcPKeBkz2W0FDSr4oCsjqB9kdKJqUyaFgNz483P8ApE/OTMtYmdnQ
 0PbA==
X-Gm-Message-State: APuU4Z+FvyvxymLmdOS/1+ifBsoOo7sqsl+XPuHgKvKIesim9DdL9JQV
 Aqv988aiMElnLl/DSfzgkp7WgrF6nkyPQpuhiJSg3if83q25NOCNYAe6TwksCi42igTjkw==
X-Gm-Gg: AZFdTZeHrOnCn5IpIIWWA/YViX6yIeyiiVE2wx+TUmaApBRFzGky9yhJNGTZgrDHcKQ
 8w8EMXk3kXg48hGIvJn1g1b5PzmT6cTziHeDoA5PZm2JD21HrH5Ujbv0otBykyLDyDVADdJqdT7
 XJ23VKjxc7gQSMo1RJJltkrGuJzv/HxIztPnqv+unMyuV0tgAXLFtZgfB37bPL2OtASOPimWb6+
 M1Tyn3t/rxdFnsZECHR1GIbNd44glHySKKoccLKN6EajyIkRVkgF4lh6VT7dK+z08+YBAF43PBs
 bDLrncA3EXPzVcsxHA4T2hkc4gvISzxrBI9M05D2EmkCyEBPm41DMd4am+jFpmp/b9HQbWv+Lyg
 I485ajv6H5zzvlDT2isHjmq8DFhat3J1JksC0Ss0Munj93kntvwIACJdi99zw8gzxLzyeJSFGXf
 ij8kMT7vmeu1GbWmT2GaC2b59CGcjRKfyMsWTVFu6QFXiX7HzxlbG/ZH2hrnvCEChiSXLpdIzNN
 Lc7iYOtzSofFoi4ExxKFt6jHxQIfDRmg0FYSMMlxDwPZHzqQDY8xik1F9cn9sSoBqmM8CVEQKl2
 9McezfrnrsNFtEhh1WMEM05tv66oZXSDJhApuVUunJskGDmwC+aXP9bBAFoIwCqT9GBMIwCDgmN
 orA==
X-Received: by 2002:a05:7300:f68e:b0:386:240c:19d6 with SMTP id
 5a478bee46e88-386241b6d72mr35063542eec.6.1796203147581; 
 Wed, 02 Dec 2026 01:19:07 -0800 (PST)
Received: from debian-zde-02.taild3f7fd.ts.net (45.62.118.35.16clouds.com.
 [45.62.118.35]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386aa203267sm78055110eec.0.2026.12.02.01.19.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:19:07 -0800 (PST)
From: Daoen Zeng <daoen.zeng@gmail.com>
To: qemu-devel@nongnu.org
Cc: kraxel@redhat.com, marcandre.lureau@redhat.com, farosas@suse.de,
 lvivier@redhat.com, pbonzini@redhat.com, daoen.zeng@gmail.com
Subject: [PATCH v2 0/2] audio: flush audio backends on exit
Date: Wed,  2 Dec 2026 04:18:40 -0500
Message-ID: <20261202091842.1469600-1-daoen.zeng@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1329;
 envelope-from=daoen.zeng@gmail.com; helo=mail-dy1-x1329.google.com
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The flush only updates the file header; it does not close the stream or tear down voices.

Issue:
https://gitlab.com/qemu-project/qemu/-/work_items/5047

v1:
https://lore-kernel.gnuweeb.org/qemu-devel/20261201152348.1108407-1-daoen.zeng%40gmail.com/

Daoen Zeng (2):
  audio: flush audio backends on exit
  tests/qtest: add test for audio cleanup on exit

 MAINTAINERS                      |  1 +
 audio/audio-be.c                 |  9 ++++++
 audio/audio.c                    | 16 +++++++++-
 audio/wavaudio.c                 | 51 +++++++++++++++++++++++++++-----
 include/qemu/audio.h             |  2 ++
 tests/qtest/audio-cleanup-test.c | 50 +++++++++++++++++++++++++++++++
 tests/qtest/meson.build          |  1 +
 7 files changed, 122 insertions(+), 8 deletions(-)
 create mode 100644 tests/qtest/audio-cleanup-test.c

-- 
2.47.3


