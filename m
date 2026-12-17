Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF7AF606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ksfOwR7Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jqmz3IC7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe0t4-0003GI-Es; Wed, 16 Dec 2026 21:06:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0sj-0002wQ-Jm
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:06:10 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0sh-0001jQ-Ja
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:06:09 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGNu4mr965439
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 qcppdkim1; bh=MENutgdSmUdw7Pwf+VcWPR2/I3r1fIU1yn3PONflT8Q=; b=ks
 fOwR7QtrZO7Ja8LGm73pbcFrzHtopPgGNtOC+zCtKjsJoiT89AnTWZvaXfC1awSw
 7Res5ByI6x+ncX36McOf9ZWwxOqCmNY/M/OpaKpphC77UTegQ1vJ1u3I1GD7V0N+
 RChqtXZr09YhW0YQNnpGahV15Dpg9//Jh1iryXwTOS9lxLmRR3dZVhp1uq8aCKIn
 bdlZk5rm0xTqNsru+sqhqRggjSSxQ07CuV+acSxSXRLQUphxH1SkKZnuS/B2RDGx
 cq4ItuJNXs6AqUATCiBOQuKrv+bOpD518EMGVCSpopRChcxMrQLWTs+OfRDldWL/
 z+GXtu9mjcwbAT1tyjEw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbhx1h-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:55 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-341eff9e381so314088eec.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:05:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797473155; x=1798077955; darn=nongnu.org;
 h=content-transfer-encoding:content-type:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=MENutgdSmUdw7Pwf+VcWPR2/I3r1fIU1yn3PONflT8Q=;
 b=Jqmz3IC74RYQmUNojIuglitiZBZjigtIgQTLxCSNZd601MiwK5xMAJtGjeKfLTBL+/
 F+vK7CO5oVKC/1dAR/DQysgJ3dieP2OtzYtuL/3PG5vElh88Oa8F1nOFgQWD67Vi3swE
 ekOhvNMt2x1GOdA3v+bO/EO1CrUkq/6H8FFK+lhutSP4Mq/ZjwJMljNXiQ/sOJhEYNKv
 zO/ZPT6nli8a/rR9ZnYC0Wm9Ue4r4EwNMwbpI6ZQnJeGSImpvhRDH57pd6F3Kcfxqwpa
 JCE7VuJbX/HiB9t5umjmIYuifEUpPkcU4DwzpLrDCjugXaJkpHTWnuCxI0p7Z8cusaZN
 k8CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797473155; x=1798077955;
 h=content-transfer-encoding:content-type:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MENutgdSmUdw7Pwf+VcWPR2/I3r1fIU1yn3PONflT8Q=;
 b=iyLXgu7sxTuUPW3V4paSYasgKpFkqvT1jJo0KCb1Nmybrdgt2G0oQ113PM9UXsTxsQ
 7unfMb/4tPe6Oi6mahb/nnQVQkNxEWA5IfffJ6q0pd3k+XuS0rWK7DqctbpVz0VVr7pw
 ywispUy30wOPN+kJpJMvSAhhrrQkz2JdCYXFSpgMkNZd6OzQKAloWwQNryLJcyHwt4v3
 994JtJCokUEluiZ7NIlO0wmqQhL0ezR0dFpQjuoQPW+rAMohRD9S8tj/NWwcjz0QDmcB
 s5VaUs5bsd+9hFHAKaL0YWVBtICs54UAV4/4OZ8fO2zrpZdR9W7+EC6Ai50jU4Qan9bI
 UBRw==
X-Gm-Message-State: AB4q+uFdH06B3sHwogK/+ELVZmtQgZXLMKKy3FKIpyC8UDu0XafdZjw5
 YVVEa3idiL14mwvYe0pMQVl8O49nit2hsSBJ+CmI/A9tOxfCD+oHbzMK0t9K4d/6CL54tILIwCi
 f0NsV7HoAcCpHqlL25hC0ensnTv3aU6oqHFyse0wnJECJPi53+ZGRiI4L2QNN7ChxoQ==
X-Gm-Gg: AZFdTZc8bDC1tEqDS8kxqV14A0HzitqvuN0Elc9MbYyNOK5KDdItgxMLdBbl6XDQo77
 4f1OcEzNh/u5Bl3Te/AZ1etNd0CuUML2a0VIZbYmDqJvVV/rQx0vm4Bc/TBYS7398Y8NcbkqWAg
 sNMwFf568YNHRCmagY2AAiJXw/xubypCqrX23VU5NohE4sLBM8ympCUOX20ruJqmLno7xf9WEhs
 4wpXHZQY7hR9CnLpRNjX00BC+Z/66/WcCPT3hakGLTPIjAX2INXmiBukK6rs9Mu9ErrqDbbjRoD
 6JO85CafGZV5VrMlucHoXXYzCdY/abhpes6xixp98KlB73IYF6KtXE5OMzIQDrr/m0SjYP4TO9H
 mtW3NNL6gwzk/nhIh1BniJFsikynSKRBx26YF8YHFaupcPilNIAjzByRJO13BdR43hQADpjRDsJ
 EvBAs54R9cjHBFNwuJFN8d7ZK1O+YD8ynR
X-Received: by 2002:a05:7300:691e:b0:38a:7078:1c21 with SMTP id
 5a478bee46e88-38a725f02ccmr326810eec.20.1797473155020; 
 Wed, 16 Dec 2026 18:05:55 -0800 (PST)
X-Received: by 2002:a05:7300:691e:b0:38a:7078:1c21 with SMTP id
 5a478bee46e88-38a725f02ccmr326772eec.20.1797473154509; 
 Wed, 16 Dec 2026 18:05:54 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419c9ee9sm16012037eec.7.2026.12.16.18.05.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 18:05:53 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com, Helge Deller <deller@gmx.de>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Ani Sinha <anisinha@redhat.com>
Subject: [PULL 25/35] dump: fix e_ehsize in ELF core headers
Date: Wed, 16 Dec 2026 18:04:53 -0800
Message-Id: <20261217020503.579134-26-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
References: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-GUID: WUL6JsdFKNBI0ChMesygybaSOvqmAzb9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfXx9ZKIoyGmh2X
 MZ0AI5Xat8iGQ9sFqjxo5KmKWCU43XaVtjU/FMyRW6rpIhwz2uIUT6PCmpiNlcgA4wPS0AOQ1aP
 fMCs8gws7LDAK9pzgMzAK4HaIbqH8Qk=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b234384 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=20KFwNOVAAAA:8 a=EUspDBNiAAAA:8 a=YYXFeDNx8urxxFB-_bQA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: WUL6JsdFKNBI0ChMesygybaSOvqmAzb9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfX3cNZo+zfgRbZ
 LfAb0iQi/98O12GCfmrf3XJw3CRqSo3WpnBON0vZ8qk0NAWbz3+zFpkzTJe8oShlS58ugiXJlfR
 k4mMcMU8zjm66cmDkTv3cKRkbo5noKTXPMpvPJiyGOl/sj8K4OgGgj5SaYePch9d4WqDZyeEWb2
 b1QcKE9w0s1rWuqbkSZPTNjQ/Zo4nRWrRitXNNS+Vne/gRinxNwfVuPb7+XETsTAH/Qs0cLLe2E
 C12LJ7rccSA20YI/B6xHvu+Fc1bvKNTGARZuHvO4rnDcXoMaK+n8VBKQL+Ep/1lP12iLOWW82DW
 FmtPZTMfbF8TrT9vB4rq7LpQFkV1BOy+q+Ym9MlkyQk7AUIsccFloZzy+TtqdR9OQBIb4QpPFvf
 gLrWIVN2fCWHygMVFWa337zT+cAfIA/IQJJgh2OVbo5c0nEZHEhU8oZV966KhJHOBzmjpKWC6LQ
 EKhepjXbDpWF/pc/Hfw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170008
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cHJlcGFyZV9lbGZ7MzIsNjR9X2hlYWRlcigpIHVzZWQgdGhlIHdyb25nIHNpemUgZm9yIHRoZSBl
bGZfaGVhZGVyLgoKZV9laHNpemUgZmllbGQgcmVhZHMgOCBvbiBhIHR5cGljYWwgaG9zdCBpbnN0
ZWFkIG9mIDUyLzY0IGZvciBFTEYzMiw2NC4KClVzZSBzaXplb2YoKmVsZl9oZWFkZXIpIGluc3Rl
YWQuCgpGaXhlczogNjcwZTc2OTk4YTZlICgiZHVtcDogU3BsaXQgZWxmIGhlYWRlciBmdW5jdGlv
bnMgaW50byBwcmVwYXJlIGFuZCB3cml0ZSIpClJldmlld2VkLWJ5OiBIZWxnZSBEZWxsZXIgPGRl
bGxlckBnbXguZGU+ClJldmlld2VkLWJ5OiBNYXJjLUFuZHLDqSBMdXJlYXUgPG1hcmNhbmRyZS5s
dXJlYXVAcmVkaGF0LmNvbT4KU2lnbmVkLW9mZi1ieTogQnJpYW4gQ2FpbiA8YnJpYW4uY2FpbkBv
c3MucXVhbGNvbW0uY29tPgotLS0KIGR1bXAvZHVtcC5jIHwgNCArKy0tCiAxIGZpbGUgY2hhbmdl
ZCwgMiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2R1bXAvZHVt
cC5jIGIvZHVtcC9kdW1wLmMKaW5kZXggMjNhYzY4OTkwN2EuLjZiNTY4NTE2OTYwIDEwMDY0NAot
LS0gYS9kdW1wL2R1bXAuYworKysgYi9kdW1wL2R1bXAuYwpAQCAtMTU3LDcgKzE1Nyw3IEBAIHN0
YXRpYyB2b2lkIHByZXBhcmVfZWxmNjRfaGVhZGVyKER1bXBTdGF0ZSAqcywgRWxmNjRfRWhkciAq
ZWxmX2hlYWRlcikKICAgICBlbGZfaGVhZGVyLT5lX3R5cGUgPSBjcHVfdG9fZHVtcDE2KHMsIEVU
X0NPUkUpOwogICAgIGVsZl9oZWFkZXItPmVfbWFjaGluZSA9IGNwdV90b19kdW1wMTYocywgcy0+
ZHVtcF9pbmZvLmRfbWFjaGluZSk7CiAgICAgZWxmX2hlYWRlci0+ZV92ZXJzaW9uID0gY3B1X3Rv
X2R1bXAzMihzLCBFVl9DVVJSRU5UKTsKLSAgICBlbGZfaGVhZGVyLT5lX2Voc2l6ZSA9IGNwdV90
b19kdW1wMTYocywgc2l6ZW9mKGVsZl9oZWFkZXIpKTsKKyAgICBlbGZfaGVhZGVyLT5lX2Voc2l6
ZSA9IGNwdV90b19kdW1wMTYocywgc2l6ZW9mKCplbGZfaGVhZGVyKSk7CiAgICAgZWxmX2hlYWRl
ci0+ZV9waG9mZiA9IGNwdV90b19kdW1wNjQocywgcy0+cGhkcl9vZmZzZXQpOwogICAgIGVsZl9o
ZWFkZXItPmVfcGhlbnRzaXplID0gY3B1X3RvX2R1bXAxNihzLCBzaXplb2YoRWxmNjRfUGhkcikp
OwogICAgIGVsZl9oZWFkZXItPmVfcGhudW0gPSBjcHVfdG9fZHVtcDE2KHMsIHBobnVtKTsKQEAg
LTE4NCw3ICsxODQsNyBAQCBzdGF0aWMgdm9pZCBwcmVwYXJlX2VsZjMyX2hlYWRlcihEdW1wU3Rh
dGUgKnMsIEVsZjMyX0VoZHIgKmVsZl9oZWFkZXIpCiAgICAgZWxmX2hlYWRlci0+ZV90eXBlID0g
Y3B1X3RvX2R1bXAxNihzLCBFVF9DT1JFKTsKICAgICBlbGZfaGVhZGVyLT5lX21hY2hpbmUgPSBj
cHVfdG9fZHVtcDE2KHMsIHMtPmR1bXBfaW5mby5kX21hY2hpbmUpOwogICAgIGVsZl9oZWFkZXIt
PmVfdmVyc2lvbiA9IGNwdV90b19kdW1wMzIocywgRVZfQ1VSUkVOVCk7Ci0gICAgZWxmX2hlYWRl
ci0+ZV9laHNpemUgPSBjcHVfdG9fZHVtcDE2KHMsIHNpemVvZihlbGZfaGVhZGVyKSk7CisgICAg
ZWxmX2hlYWRlci0+ZV9laHNpemUgPSBjcHVfdG9fZHVtcDE2KHMsIHNpemVvZigqZWxmX2hlYWRl
cikpOwogICAgIGVsZl9oZWFkZXItPmVfcGhvZmYgPSBjcHVfdG9fZHVtcDMyKHMsIHMtPnBoZHJf
b2Zmc2V0KTsKICAgICBlbGZfaGVhZGVyLT5lX3BoZW50c2l6ZSA9IGNwdV90b19kdW1wMTYocywg
c2l6ZW9mKEVsZjMyX1BoZHIpKTsKICAgICBlbGZfaGVhZGVyLT5lX3BobnVtID0gY3B1X3RvX2R1
bXAxNihzLCBwaG51bSk7Ci0tIAoyLjM0LjEKCg==

