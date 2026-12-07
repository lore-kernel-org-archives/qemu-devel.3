Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D9AA606A6A4
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 21:37:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wuh5L4BV;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HMu/1XfR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xagNs-00064c-VD; Mon, 07 Dec 2026 16:36:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xagNq-00064G-B4
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 16:36:30 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xagNn-0002CE-7E
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 16:36:28 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7L3DAc2942651
 for <qemu-devel@nongnu.org>; Mon, 7 Dec 2026 21:36:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=2TkM1ysj9eGoUHkc9Z0lyI
 K7qVEp7UcMmu/iesxst6M=; b=Wuh5L4BVx7u99zKIVxbiwo++6yjaNV+wyJ+zx8
 /x+N9eNCdbi3GJB3Gi/wUfsgMJajNVs6+P3qstgxX6DzF2EJMWYZrqXJ6botqgMy
 h61W4y2bIVr6JFKq2c1XOT8NPgZ+ZH+SrwKAyUzRxJeE0mMQ3TvukpcL7vECOisz
 TNpAoZfYte5hDS20ObkDLwQlU0eWLOqP4ZLUKPtTaH5A1twVciILYpK5pbAffUO5
 YPsfZ/5foq9mNfTDbgLeN4oafQ84BrbPCWd0HwWtmIH7Q6+u7yKWHicv5a9xxMJo
 mDxTaExK3H/I2bRhkfWrRlmU0VUUXjEsKgnIItufUFrayMNQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsjv27-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 21:36:22 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94a75bc3ba8so603884685a.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 13:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796679382; x=1797284182; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=2TkM1ysj9eGoUHkc9Z0lyIK7qVEp7UcMmu/iesxst6M=;
 b=HMu/1XfRoTNdA+4m9QeuYyaXilOGbMmmKii8Xew1Fu/MfKtwmfbedpKLMsJsqldlTl
 eW+hMW03TRHJZrb7BbDY3yGHzvk2lbonY7a+xhdYzq4r9SPv3t0Fb8F4/dLyZnoKu+8m
 GxdYozri3gpe7+mV5YsTSAG16g8ussQgz/MLxJufg/azeBEdehineS1nCwgPXpKYnQ0F
 1QvfnfOcdkcp51/Hp8SNMPFLzoc9zeFxRNQDhZcvgWUXjwt3vdIC76+0Neqpgz/N4Ulg
 TxC0R2Nq+V62FHeDZTAeYv9oT+IhiDU0A2FMwougT18EzMMb9vglmEkEkAxsPpAnZGKP
 LTVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796679382; x=1797284182;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2TkM1ysj9eGoUHkc9Z0lyIK7qVEp7UcMmu/iesxst6M=;
 b=lypdYDbgEE3deR4PzP3SAfxpyiENmfGkvA2ZMOZS/YKdzecq5OTeyDWff/glDCFOB0
 Qybzunt13AKGQjnmOLAz29XgrYM8sVavEJNsjYP18067/+UZrP7vzX/yo+qpkucR0fNx
 B7vUOTEzoPQbF2FbybQwfje0NTQ4yBsS5FYnYQSKTEcaZuZPQh/SxB6BBhcKQ6bPI4zt
 WW8D5v89/RoAhO/Wm1Dlpr604e6v/54C5OVJZGbHMQSizdNfGRueWRsclIeL3+UcCEYl
 Q06FmjHnK6xQ/TqBGdvTo4hyzxTrNjBvG6xG6x13c64/UfvY4xgKlexvgfr7mG70VW+O
 9RLw==
X-Gm-Message-State: APuU4Z+sirou3EmCMdbkfE/m+eR2fWA2Mbwg22HRgmlgVite6NLTCKCd
 ukZboUfjsvIm4D22LidVpHRMRSPop3ROLlxyqVFWTOEj0lHPuQ5yIApCd6pkKGOtLg0HitU16R4
 g01COTyN83PsVfPNgu1snDaBshHo+FBqMSzLVmsxzlIe8GnOryMiAfDAj19mfULhpHisw
X-Gm-Gg: AZFdTZeWgrheH3IOyjP7Znim1BPM6C7ixE09nD2TB/ffv3VIjHsUffLQ+4my3/2xeRm
 KJYWUYpyQW5SWj2p4nHE+ZD3S4vUTAex7TmO7pkfhZBsTT6IFyoKJJS7NYtqoj7PeCsnSNlEbOU
 NMxeCt2HLOQbcuBiEOl12kY5aU0qSQQmcpZOF7R/2/Q0QQF4Gq0cxkH6eZsqjASEndhnPjXhltt
 AAA+jMIO3pXsde5ZOdvJyBQLmiDY6a6L7dtq30O36i2f4+BGP5qj8cuFlgQGTLTPj2x2Py4BGAk
 U7FtYW4EhGlNxNCAcbgZ+FeaxwelnqXM6mhjDQfRJjpQ7CCCrmx8k/H4O7+NR3MSb7MswokdYt1
 pjNHRdBSdEQXgnBhh1wkOIxJe1tNTwOU+EQ0IUsWKvgPVBU1TZex4gcWM3iey+fhKGHucQ+IgNz
 suj2WY4tEqIllpgQ==
X-Received: by 2002:a05:620a:4451:b0:949:7572:e76f with SMTP id
 af79cd13be357-94a827dd6admr1715041285a.46.1796679381989; 
 Mon, 07 Dec 2026 13:36:21 -0800 (PST)
X-Received: by 2002:a05:620a:4451:b0:949:7572:e76f with SMTP id
 af79cd13be357-94a827dd6admr1715038385a.46.1796679381625; 
 Mon, 07 Dec 2026 13:36:21 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc07c52957sm4449875e9.2.2026.12.07.13.36.20
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 13:36:20 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>,
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH for-11.2 v2 0/2] net: Don't assert when net_socket_send() hits
 EWOULDBLOCK
Date: Mon,  7 Dec 2026 22:36:11 +0100
Message-ID: <20261207213619.22553-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfX8Y92tzp/NlAO
 CO77OniD5IxNv/niX6Uoz2N75ESxVLdhn9pNDFHfxo+vSRZIkQFLEnfDg6jP9cMLQE9FOEHgHLj
 +eZeDhEErABVP6iWtyENgf3Hff9oDaw=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b1726d6 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=S87f6xaWJwKkEOxv6soA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: TY92pl7Bz8kg6YVQMMP0vZM-Q4xbktXy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfXxyo21SGpe7D0
 OJPySK14w7XK6g6SihuJUIuIiBdbUsZFwY0GAhLBXGuPZ5/oSmh3TpLWCpe3kXmu4BBe3Vsz4iF
 qe2MgrqcpsXz9G3S3mxw+Ig4D3w5LKysgjSp9N4eC7t4t7ZrLjZ17idvpbGAdMH0jh87+YP9hUW
 DywNb3fKnidVyYOedo5D+HTZfFdoD0AenzwJV20dtQbCrgFB6JPJaGdzA1csgl4y63uswR1dRz9
 BFKFNcyKf/z4xldhwUDfFbe143rrxlueJTuXy3RT2BdRjbB48aGo9DWkJ2mmt309est9VEd4a+Y
 PCrK4YJtw1/kRs9do+k5VGFF3UCjNithLCSFtSxkSEFllbgpKvtZVRIwcX1YbH6MM8PtNwEHlkh
 0E17AUYMh22WQCDX9/XYDAlcy7jZYEoOo276FVW7fu0mWnQu16lqN+wKfgifh48qLk8Ef8hvfHh
 BB+oki0M0HKFK/dwJ6A==
X-Proofpoint-GUID: TY92pl7Bz8kg6YVQMMP0vZM-Q4xbktXy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070076
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Respin of Peter's fix [*] with net_stream_data_send() fixed
in a preliminary patch.

[*] https://lore.kernel.org/qemu-devel/20261119183939.3421111-1-peter.maydell@linaro.org/

Peter Maydell (1):
  net: Don't assert when net_socket_send() hits EWOULDBLOCK

Philippe Mathieu-Daudé (1):
  net: Handle QIO_CHANNEL_ERR_BLOCK in net_stream_data_send()

 net/socket.c      | 4 +++-
 net/stream_data.c | 7 ++++---
 2 files changed, 7 insertions(+), 4 deletions(-)

-- 
2.55.0


