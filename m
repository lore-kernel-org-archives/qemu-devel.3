Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7AE606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 18:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y9lpAq1W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D5LhFt15
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb04C-0001gB-0e; Tue, 08 Dec 2026 13:37:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xb03s-0001Xe-9P
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 13:37:12 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xb03q-0001Q4-9k
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 13:37:11 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8I80Yd2955396
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 18:37:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Jmpf1r6D9iqmvrJOgAsf9Re7tiYqeoWtQ129DgSxI34=; b=Y9lpAq1WCB6rfLD8
 /Ldt7bZ6c8L+HqaMhjr6QZhP8hcDh1EnZpuhQ5lzUyCfhxG3/CQ0r/9GWF7S752p
 35fFk3IT6y8IVucfc6MnO+Kv/JMwZCcljJGEYwdamrmyNPAzUldAS7NbwXw4eOtI
 rPyOq8PYAeU9DbO0w9jQiSP2qodK+BMzN9VRjwcODfJV1xzmL4rMSyZJKhHGdgQU
 ROym+Ke/BK94tCqe46KMrIV0HWUj8oN1d/uksVj+3gCuIWoIT8vX8grGGBZGMzrH
 CVcR4w60WDi2REjM/Zf34vVEmZRwskXTr7zcFbM7EQgiFiHBORkQq/HW83Pgqbl9
 m2JXCg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebeab696-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 18:37:09 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-949b0d3232fso26673685a.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 10:37:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796755028; x=1797359828; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Jmpf1r6D9iqmvrJOgAsf9Re7tiYqeoWtQ129DgSxI34=;
 b=D5LhFt15GMeDpv8gSzoeJnksbLApc3UQECjx/AyAHf3vWgB8XWxj6MPwNbSUECOUjf
 OwHAs2BVPX9qi9VAjYflFEX6Ku1W0YxxM1FW3awN2RVbDJ2RcCIJ3KbWR9lojTUuasHW
 kz+6oZrmnwvqPzTb3CYI8WL6BRaFqAQNNkIoleomWikvs3FgEMea/y0E+ORNxpALZ2Da
 jjLyaabqe5cYqBlCqhIJNmtWJ/lxKoLGxlzteQqfeZUzg5T9/bTfbSXVl822GZbz7h8h
 9lP3c2Re0e9iJ6yofmxdov+GKbUwAEk9mmkjVCCCTa6i4ELlFcr7d1XRAwGyNNtZsKNZ
 +F2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796755028; x=1797359828;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Jmpf1r6D9iqmvrJOgAsf9Re7tiYqeoWtQ129DgSxI34=;
 b=ZPwPjofG6WTN91p0kxqJH1WvOmFht0gzVzDPA/CgeGWkQMY4hZa2+D5tw03HMmm8cl
 uJvhJtjZbuu08vXwZuzuuKImsavCCtP5ik6zQMGBYqPKAHp/JEXHL8KODUfT6AbIgE3n
 jfzBMiEwGGvzZ55FYD9I7c7GRlEuFoVcM2F7w/PKfl+DcsqEEKqRgRB97eOrh3XJW8OL
 unBAPylV7CT1dl4cHi6tw5t3PMYA8OkbZswnPnWK+Mh4Oq+2guI8MvFFFelVYtUJYB18
 LLcislWhmRyhYQEJubYx1l2gYtbn17inXtD0MBDU+GtbvdpkcG/R0Q7lHm3Lc7Mr2RcC
 RNFg==
X-Gm-Message-State: APuU4Z9Nyb9TnHhT2Xp/lFvCWuDhpwcXwFSXky/f7QzwZKcQhxKR0FKS
 ZES3PcOSU8qGUsUyyJH2FpU09AMbCjnuCNYcUQaEn3tyIMrseC7OX8+zlRTQ9r2txlWv8eZtp+E
 03PLMcGbN1LfEXox/tle5YfMw4Kfz6Q0/W5nELVPHuXLSAuips62hG34LS0nQvyZVZIow
X-Gm-Gg: AZFdTZeSm1C24h3TZS2BfuhLMGs5elymR4giO5LizgSg+7TGD6lPTYlpnAMxmVe7v5Y
 zRvgQk8Y6wbfM+zvPGeRO8eKlT2NHETOOAsKiLL1cxzJQLq/BqaSBzOvbDy1b2V+OOhU/GLG8OY
 O218Wa6kfAXZkWvqD6UgXve+rlYtm3kGd4FBNHorrstuvJBoVobNYyY8KjYKsntGZOdzXCPiWBK
 3r7DlsE6+ccJxMfyzt3Mn8c9PXHyA+SF6dsPKbXOs4yfCx9Hy8Qiqv5ZCZEzFOesQMym2wD22LJ
 zfRBq5Ah8eDMqzmwfJeU92eb+lJDsaDCH3wBHnhYXHMM6J3Fhcs/60JjMc1YSs5emHA8f3jVBFv
 c5umZ6ViauWNl48+JAGn+SE1scz9UtXs7oel6/+y5WUyT9sFjiUFvV5YHp/S8gZENRYtRRyaiQZ
 kbti4JW/tcCebM+Q==
X-Received: by 2002:a05:620a:3951:b0:93f:633b:ee1f with SMTP id
 af79cd13be357-94ac2e4a56fmr85262985a.28.1796755028508; 
 Tue, 08 Dec 2026 10:37:08 -0800 (PST)
X-Received: by 2002:a05:620a:3951:b0:93f:633b:ee1f with SMTP id
 af79cd13be357-94ac2e4a56fmr85258885a.28.1796755027854; 
 Tue, 08 Dec 2026 10:37:07 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0ecc0639sm3056905e9.2.2026.12.08.10.37.06
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 10:37:07 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Subject: [PULL 9/9] net: Don't assert when net_socket_send() hits EWOULDBLOCK
Date: Tue,  8 Dec 2026 19:36:03 +0100
Message-ID: <20261208183603.93556-10-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208183603.93556-1-philmd@oss.qualcomm.com>
References: <20261208183603.93556-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2NyBTYWx0ZWRfX8OsY0SIOZY8p
 OjdfYCvURM3YkcWUgV+3CwAEjliMgX2eANQ4nr+4g8UJzBz4jpGy3kHUb0t6k59wp7XDMT+jpjD
 Q/BP0f7dh/mDd41YxiriY9dbnzY8TYEWBsN2rk/fNcf0oQAKoFQT6MFOv8I8ra7Wr3k2L/u9Yu6
 we0nY77pO+haODiu5V36BPt4nJvxl2EuTe32cGXq8dAc3/GidqFi7j3lIAsgP1yGejMPBoFQWGd
 UO42T+tLBV7P1t0wznYsfvECoIqx4z2RD1Pup5IC2ZYSH4hN5KBb2Ev5U4OraDvECw208IWw/A5
 MdbrHcsiAyzszoW3nrmVQbSF4BJpHmUwctQnv7p9shyq87osIS0gvYGlITaOYFstYWkR52Y4dSi
 jpuS0UP8VpbF1WrngSuSOEIMOZGe8/MeskaKaG4HUZXKnif7coVCIGASRsnoW3CE1RuzVytoqRI
 XrgyHjEvGTNdj1SHvDQ==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b184e55 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=p0WdMEafAAAA:8 a=KKAkSRfTAAAA:8 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8
 a=NDoJRqu3gjU1YLAsrAgA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=cvBusfyB2V15izCimMoJ:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2NyBTYWx0ZWRfX34avvnR3JfJc
 J4Cs/SzsdN4q4tywf8o4amQxktPsN1fOb+Z8i8abKzRYPVNr/yPfepMRQPd/HH4eSsCFvuuphF/
 P30DlWh6gA8VQGhYnyOq+Ci32mr76l8=
X-Proofpoint-ORIG-GUID: D5Y1E2rI9ApB7PwKIifNLpPHdGGSIuHS
X-Proofpoint-GUID: D5Y1E2rI9ApB7PwKIifNLpPHdGGSIuHS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080067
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peter Maydell <peter.maydell@linaro.org>

In net_socket_send(), if the recv() call returns with an EWOULDBLOCK
error, we continue in the function to call net_fill_rstate() with a
negative size.  Before commit e9e0a5854b6dc, this was harmless, as
the loop in net_fill_rstate() would not execute, so it did nothing
and returned.  However, in that commit we added an assertion that
when the loop has finished it has completed handling of all the data
and the size is now zero.  That assert will fire if we get
EWOULDBLOCK and pass a negative size into net_fill_rstate().

The code as it stands today has this flow of execution because
originally net_fill_rstate() was inline inside net_socket_send(), and
so it was perhaps a bit more obvious that it would do nothing for a
negative size value.  However, now it's out-of-line it's definitely
confusing to call it in the error case.  Return early instead.

This fixes a bug where using -netdev socket for real world workloads
tends to cause QEMU to hit this assertion. This bug has been present
in the code for a decade, but recent changes to io_uring code in QEMU
in the 10.2 timeframe seem to have made it more likely to occur.

Thanks to Alistair Bayley for tracking down the cause of this bug and
suggesting the fix, and to Travis Frisinger for providing a
standalone test that triggers the assertion.

Cc: qemu-stable@nongnu.org
Fixes: e9e0a5854b6dc ("net/net: properly handle multiple packets in net_fill_rstate()")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/3285
Suggested-by: Alistair Bayley <https://gitlab.com/abayley>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Message-ID: <20261208153541.89661-3-philmd@oss.qualcomm.com>
---
 net/socket.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/socket.c b/net/socket.c
index 1ad03fc9d455..eb0fc4e404b1 100644
--- a/net/socket.c
+++ b/net/socket.c
@@ -162,8 +162,10 @@ static void net_socket_send(void *opaque)
 
     size = recv(s->fd, buf1, sizeof(buf1), 0);
     if (size < 0) {
-        if (errno != EWOULDBLOCK)
+        if (errno != EWOULDBLOCK) {
             goto eoc;
+        }
+        return;
     } else if (size == 0) {
         /* end of connection */
     eoc:
-- 
2.55.0


