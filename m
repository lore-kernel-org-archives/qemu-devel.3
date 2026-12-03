Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C43606A32D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 07:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ea3dieDs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gG6/v+yq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ1A1-0003nN-OB; Thu, 03 Dec 2026 02:23:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xZ19s-0003me-Rs
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 02:23:14 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xZ19r-0003Kk-9i
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 02:23:12 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B36k8d93897316
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 07:23:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Jdsqq7o+fzbTT9kxFaF1x+yxtnv9yRL2L761wtF3GWs=; b=Ea3dieDshjQwl5xe
 a1gD5S7/LlSpX9fIobBngBXfj/nY3J22SakBrS3cEw6JkvAqyYdiG1mtLYJlhdwm
 8YT0iZQx0Vx42t/mfsXkZGs+rwPmIbG2S2FNRQ/j3ySUHUxeS/n2wev1UaUr30yw
 1jFs596hzNy//B2BYa79zm0IKteQJuMcGTl73OPhhaUSYIi8nmKURgNdLTlN06t8
 Fb56RMkkYObzslvcT328zI3ZlR6N5WA30keHHfKXogGpT+jDMfyhLVt4xgtKliQ6
 EuZsGwzuqkDLRtLgvDuArFhBBmcFxorY85ir8694LI+rYIQGEz1ztjD+jFSkuWb8
 Met/iw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4janr73jys-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 07:23:08 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93f20addba1so2151790385a.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 23:23:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796282588; x=1796887388; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Jdsqq7o+fzbTT9kxFaF1x+yxtnv9yRL2L761wtF3GWs=;
 b=gG6/v+yqNQd7JlofkfXnlvXr3NvgDDrZlEaOnDpaUbxN5AyEBaRBpJbKfjlf6OjqZM
 DoaztHmQWD6GkFIF+c7cpJRQ577QR6xmIV7S6E/Q+jFBbGUFbrO/teITtqynrm/77Eox
 KPJW71P4PtI2JN0i3YhHmI0TFmgUIG1+lwKXnOeTlCkydXWR31U7nz23W0JjTqBGgKYE
 Zfg4XU+VaE0VTEqSfeCrwtueieME5wC48jNn/ofwV/EZzIUfHyWiUx5XH5Zvsz6HNKOB
 fszG0wa6fJSkWIxtCoMLKyE8W5Jk5+lKhS4AV9GOe73TmVTDUlDgGZ1vJfdKMVbW1IWD
 oGkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796282588; x=1796887388;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Jdsqq7o+fzbTT9kxFaF1x+yxtnv9yRL2L761wtF3GWs=;
 b=gJgP/YlF74uY08gvcZHujYC51chsEvxVLDB6iJ7APGwftX2ggxeItqwVBIBkF0DeXd
 zt3zK9G6Q31lqwN5OEBevRvjWbj2tu25F47hyw9CVByLXPOEjVJztrY/eBF66LKnUc37
 dCXf7V4VQeBehgctksDNVAYfWBIzMLVZWIWxBy789aKDNfajZMeMs4ygMYS3lLQSBYqe
 bhc9V6HjuJKzb1gyCS6bJVje/nj4L41PwZZGHO0dqAyIoXnxvu+ShV4dLklAytgfjDFZ
 cTVEFKKNz3t4UmXZ+UISO/BDUxZERiQYAu5qoPrafn61ZCPEJt3MPgOdnYrSXj1K/KQo
 UlgQ==
X-Gm-Message-State: APuU4Z/M2eOXm7qsswJk8vIuORvlYrm2udKhMKtA0jkLaRUrTdb/hy8e
 kv2fhhBuzNMtQyh9H2QnZtCPiiXyR2TWdLHOdd7bGLva+xWQN1oXqejt94VcIVERZTFx8qQWr/Y
 DjCCPzqZBNMyCykj1ipn3L8BLEqZEF0QNZFLGj788LUqWR2yZ8yJh0Hgwv4kVoz9eWw==
X-Gm-Gg: AZFdTZe4dgah0xs7ARqs2HBS0WrRFHGaWEzSni73Ry6w7bNbbPQSUpxU3HVDF9mPXyJ
 /DkkQnbMC+OrpBikTA8CzSQHRwz8v5PLHeyOEpBLXwVwj8FRk2naVdvo7COmG66sjuYifwYhs6R
 vvluPm90G4/qZvCRW/edpAbfwh73N0+uVeaGey4EMggk4WNvxjhAcrwtRpLIlfTkOQ7LffLuagF
 UUpJgsM4BdzGYj1L+e6i/a/XknBLl4sloSw0Y1uy3Ezq9wf2CHXyteYncsBB9jw1qCwThwH5Ojd
 9giA0tk0BW+0aSLLDqPYwZ4ySEvoNpgYkFSv6VnXuOr4ZMbmyAgEjC8EfRdBdhX4uGW6IERjGzF
 v/SlJ3MIQMu7Bqdemc6BbPM5KTOZwoHlqHUX8Yy1MBumy/4fYWN/PZF8lMMIwAXXXee7qqrhQtf
 cV9gMWsR3laD6DxQ==
X-Received: by 2002:a05:620a:4481:b0:949:7502:69f with SMTP id
 af79cd13be357-949bab34948mr7777725485a.78.1796282588252; 
 Wed, 02 Dec 2026 23:23:08 -0800 (PST)
X-Received: by 2002:a05:620a:4481:b0:949:7502:69f with SMTP id
 af79cd13be357-949bab34948mr7777722585a.78.1796282587751; 
 Wed, 02 Dec 2026 23:23:07 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe21895edsm32033065e9.15.2026.12.02.23.23.06
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 02 Dec 2026 23:23:07 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH RISU v2 2/2] configure: Do not link Makefile in an in-tree
 build
Date: Thu,  3 Dec 2026 08:22:51 +0100
Message-ID: <20261203072251.54207-3-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203072251.54207-1-philmd@oss.qualcomm.com>
References: <20261203072251.54207-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyOSBTYWx0ZWRfX+6Z6F7j8itFp
 B0bETU0gmSuQHgsrftL/t/ex5MQQGM2d5W8JNWEuntDdGuyEIA5tNcE6jUhLXvPOs1UP5/ZocpQ
 mbibUcBoMJT+eHz7GzA1459/EojpL+s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyOSBTYWx0ZWRfX2RiRToMUwM20
 QL5owzaxALVKAdulFIuaK8pG/DNN4CD7FoAlkRcb9n3nyJwEuZwq/2koIcdeLaBHMJJsAbxymDw
 yGblT0eLfP3pryMi9hQTWCIuEk5ptjnZm/Abgnr7BpEYfW68TvWmxa7CkckhRl9UWOQqWBGpA/w
 88HhjZOn61x8Y3F+H3uBKIiT8pP8QzpikZHiTBDE/lmCnK8QTTy6OOxJIkTtLckoA/ZrS/naMGm
 QLTo+wYPTRGCt53aPa0hybxMR490Jzr8kQ61ry/6scgWfb4MVFN28cFm0yWZD8yvtPzB8oSnEl0
 7n5iV5r5ngn3negiYFe3Ec2AKE0dPMODHs/WDic0qBlsVzYy2PHKzuKIB3jpToGNzB4h/CdK9H6
 3SX1FW4UizbA4mYCGjXaZ3YvN2bA95v97KvKlJ8XHaCzPW/Pvo7ZH5lwH4LF/4x/oeIYD2+BQ+Q
 UDQjG1jlKpQeA696A6w==
X-Proofpoint-ORIG-GUID: 5BYvc2OIYFP4zCUuglr6r3p0MskU4GWq
X-Proofpoint-GUID: 5BYvc2OIYFP4zCUuglr6r3p0MskU4GWq
X-Authority-Analysis: v=2.4 cv=fYY4WEQF c=1 sm=1 tr=0 ts=6b1118dc cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=MvaHch8bdXoPbghgTEkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030029
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In an in-tree build, 'ln -sf Makefile .' replaces the Makefile
with a symlink to itself on BSD ln. Only link the Makefile when
building in a separate build tree.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 configure | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/configure b/configure
index 6ba8f45..ccdf63f 100755
--- a/configure
+++ b/configure
@@ -191,7 +191,7 @@ fi
 
 # Are we in a separate build tree? If so, link the Makefile
 # so that 'make' works.
-if test ! -e Makefile || test -s Makefile; then
+if test "${SRCDIR}" != "$(pwd)"; then
     echo "linking Makefile..."
     BUILD_INC="-I $(pwd)"
     ln -sf "${SRCDIR}/Makefile" .
-- 
2.55.0


