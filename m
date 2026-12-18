Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20E20606A331
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:09:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=d0ZpdYV/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaUz-0000ue-7q; Fri, 18 Dec 2026 11:08:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUk-0000sB-Em
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:46 -0500
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUi-0007kA-AM
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:46 -0500
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso7289145e9.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610062; x=1798214862; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wxMDZ2nQvloqn4qRCWfmJ4tCzTipthk8QMw0hLO/8r4=;
 b=d0ZpdYV/EXnFWaHSt4G//NSRL+V+u8RXTSCKuKbRErnyRrYxQ+ELYDtinVhZYWV3rP
 awcoe/RtWqO/mH4vD8Xkk39qPD7fL1x3tOPK/f47ZUOs1jgveLTzDK1vi4WfcQBau+Xa
 9fFrAgwBSJJs3hqA1j2S/rr6M8XPMYAQbbGezsmvwCceuQ9UoCJ102V+me8pPPYFQNgV
 EjRXeuCen6LAH0pdvzWH1hhaVovAlM36xMtkRsUc0IrZ4XU2E+DRs1nexWNmZn5xhCPu
 E/p/OdbTtTPkJ+1OzRV2Ty126u5xDMMkQsED+dFp6n59F4h21UsKaWzu3y5B5Xn5o+7s
 efhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610062; x=1798214862;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wxMDZ2nQvloqn4qRCWfmJ4tCzTipthk8QMw0hLO/8r4=;
 b=feI2Dcvc7qlZfFNv/tkprLFaPP+JBX7LLyS5+89w/iqQVjMQ9jKoUy+icJpL6piCV2
 4wy8418M15QvBitHRwcKPtkImP4cAsRycGNsgCCQXpFwS+EHG6X7ybu8KSW/4kzw8aIS
 V+XOlnkFusSwaMGRMQXyBQlgr5PIrR7u0phq4FOj8W58lZrdfIwI8D6bBXGgtP0Jf/wV
 k+diZ/1cyWTE5o0/SoOlfKyag1C5ODI2XypNveun5zA/552sMH0ccGMEeMIU79bfZYdp
 hEBFsvqSsOscLu1omyBK+rTbtxmOXZ6J5VmGkVHmtHnYN84utiN8WQLSANfsCU/MqLCO
 G/rg==
X-Gm-Message-State: AB4q+uE9P9BIVIbvvCVQXMUi4veusO2j9dv5xEOY5oM1EL9I4bVolZBM
 3OOkPgvqeuyyvBKJ4POnrhDj3fM0NH/9QKC1ci2RQdMXmceddWFUXmFVpV/UHx0u4Y15dCgJ2hf
 qBCrJdAc=
X-Gm-Gg: AZFdTZe2hnu50/CQlthAqVMLV3NiOUrA0LGfqUOP0HTYQc2kD0m5Tj2Cdj1QnaT8twm
 oEpx/QCG3EB3WZz0Wo9979MvzER5lJvh0FmDF/5GEuoMhhncmql6vF64svdq6t9+838Wy4YFbKD
 6wHJ8Q4vmxXrWJFfbnffIXUP1osuAMsVr9Chf2NuiSIIcrOfWMBmhaLVR75k1r8+cyy0TkRIfyP
 reHLOXVPpF047M7RekJh3o3mJCmOQUimijHT3VYfNDlfoHKFVbt57MQT5DJyMgyrreDYXiS/+kQ
 4pOsbOhmgrWWzpNjKyBeZYjLlFWCALReYjUvhOB0DCqW/CR5Zdz7RR058ghGUBv6oTv5+Tsq5Of
 qOoje+f3Wa8Y5GgyrREyrFJXSclLMcNzrkOpBnauGp7O3pKU6Uof1mVwwz/9Oen38xywvKCYrRW
 oAkgl42VRcZe4hnF4Jkfhk0kS79gplotFayQIZd3Kyd7hhEIPLw9Za6jHLcGB+jcZr6vNnC/k/H
 TflOY+w/XcL3yMf6iVNtkSr2G764IyHnVNqLjeJGLrtHchfIrRbdI0A/j1PXTLX1zUVQl5dJPIB
 OphgTEitFlCVrkVhnVQ/r7P/EdYAAP9PG2Y+KlFcDGthhQi3a4Kh9Szk+gbQeK40faAx/GrLNRY
 ny1EZxHTUmXa5/JOHYcrMpejI6an6Nef098jdzIMSjbbwGbpBQLD3SlE=
X-Received: by 2002:a05:600c:46ca:b0:4bd:8348:62c1 with SMTP id
 5b1f17b1804b1-4bdaddf8e81mr7739625e9.15.1797610062441; 
 Fri, 18 Dec 2026 08:07:42 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.07.41
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:07:41 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 05/42] docs/devel/testing: iotests check script should be run
 via 'run'
Date: Fri, 18 Dec 2026 16:06:59 +0000
Message-ID: <20261218160736.656188-6-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::330;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x330.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The iotests section of the testing documentation suggests directly
running the "./check" script.  However if you do this then the
script complains:

WARNING: iotests is being run from outside of the configure-time python virtual environment
[...]
Please use the meson run script:
        /home/pm215/qemu/build/x86-tgt-san-dbg/run ./check

Update the documentation to match this.  While we are here,
standardize on "run from the root of the build tree", which is how we
generally document running things under "run" (e.g.  the functional
tests), since the iotests don't have a dependency on their current
working directory.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
Reviewed-by: Daniel P. Berrangé <berrange@redhat.com>
Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Reviewed-by: Eric Blake <eblake@redhat.com>
Message-id: 20261106170158.3858169-1-peter.maydell@linaro.org
---
 docs/devel/testing/main.rst | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/docs/devel/testing/main.rst b/docs/devel/testing/main.rst
index b0ca37fe2ba..bbd6754b02e 100644
--- a/docs/devel/testing/main.rst
+++ b/docs/devel/testing/main.rst
@@ -271,9 +271,13 @@ than "make check" tests and 99% of the code is written in bash or Python
 scripts.  The testing success criteria is golden output comparison, and the
 test files are named with numbers.
 
-To run iotests, make sure QEMU is built successfully, then switch to the
-``tests/qemu-iotests`` directory under the build directory, and run ``./check``
-with desired arguments from there.
+To run iotests, make sure QEMU is built successfully, then switch to
+the build tree and run the ``tests/qemu-iotests/check`` script via the
+``run`` wrapper which sets up the environment:
+
+.. code::
+
+   ./run ./tests/qemu-iotests/check [args]
 
 By default, "raw" format and "file" protocol is used; all tests will be
 executed, except the unsupported ones. You can override the format and protocol
@@ -282,22 +286,22 @@ with arguments:
 .. code::
 
   # test with qcow2 format
-  ./check -qcow2
+  ./run ./tests/qemu-iotests/check -qcow2
   # or test a different protocol
-  ./check -nbd
+  ./run ./tests/qemu-iotests/check -nbd
 
 It's also possible to list test numbers explicitly:
 
 .. code::
 
   # run selected cases with qcow2 format
-  ./check -qcow2 001 030 153
+  ./run ./tests/qemu-iotests/check -qcow2 001 030 153
 
 Cache mode can be selected with the "-c" option, which may help reveal bugs
 that are specific to certain cache mode.
 
-More options are supported by the ``./check`` script, run ``./check -h`` for
-help.
+More options are supported by the ``check`` script; run
+``./tests/qemu-iotests/check -h`` for help.
 
 Writing a new test case
 ~~~~~~~~~~~~~~~~~~~~~~~
-- 
2.43.0


