Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250D3606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 18:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=AJFfl4jG;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=GpSYZDMR;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MIvWeG4C;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Pxuf2vqL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cy98xytuQhX8AZZ0M7gJuYP8h70rd0DbpRjkImCJdio=; b=AJFfl4jGmsPYmZLgQ8q0LsmU3l
	pU6zmMGTM+9x4PifYzrz/MlX3Oy5mQfUT7tontra7McB778OTc9KyJ5S3GSgEqBIur3EHJI1Ku2qb
	DwTORxyM5Xlf/AiA/qlmxmPtns8QuFHLBZxu/rcHDwoRpHBSpFfDZOGXVBVjZBtb8o5I=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdAYo-000000005Rc-2PxL;
	Mon, 14 Dec 2026 18:14:06 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdAYX-000000005R7-0UB6
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 18:13:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PWpoDB7MgXDmr7hTrO+RVfKlgdTXc4NDmkt7bjrH21w=; b=GpSYZDMR+YXRohFY017THLxsIy
 xTAF9QzSuRng5QmnEWKB0rWK9niD8Qlew3B9eKhX9KpxSgy+WVjNm1RF1rqggqtbRymy0COmN4DRf
 MruwoQH8eB25aEthO5emvMw6ppxnRtwQO7IEOr3NO7a2qgEQGErcv5/w9u3VWLCQlF2M=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PWpoDB7MgXDmr7hTrO+RVfKlgdTXc4NDmkt7bjrH21w=; b=MIvWeG4Cya8DaQSqLmLZeOThbs
 OtUItHIpinUtY0bswc8I/4+BzEy23xFEwDs+v48A3PdMwoJlHDPlGZyAJVu0EgaCBXf4+8Vw3aNzZ
 rF1CpKp+6rhH7ceaecdeP3jtnarxTQERDskXVNnt088jJajocMX08Y0cgj/f04Tmt2Fc=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdAYV-000000004jP-12Hm for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 18:13:49 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so2699125e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 10:13:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797272021; x=1797876821; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=PWpoDB7MgXDmr7hTrO+RVfKlgdTXc4NDmkt7bjrH21w=;
 b=Pxuf2vqLRQJL5OO4LMJQjknGoikUCcdCjPE+2WNAJ7WG1HjAWVaaagPPcI1FKRDySc
 /WOAHQtMLMbvRHypfip0PmZnPpHF6pa01pZN7krtBD3OeCvlR1F+WTL0BXrtjy2aKxdm
 0DJEL8WY6qKsNQyT5zBk5pnccUHFeheNTLoF5DEsyulnrHkudwVPmubwifnaNBVDZ4a/
 InfY3Gzadmo9rRIpfhMmYs2ZdxUaiiB4EX6MQgMJCxw6zYG63FkIINuiSh8RnGzEPW1W
 jpcBzp/P6xxybI6jXt9yEWq8zO8cQ++88El4kb514xisCsbbZtvkmFinD0RGTMcGT3EG
 wy1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797272021; x=1797876821;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=PWpoDB7MgXDmr7hTrO+RVfKlgdTXc4NDmkt7bjrH21w=;
 b=y7SI1ssfWUkV+V45Gy4ibFOB8frjB8NZsfRHMDm+I3GNmjsVfV3+T5EHpecWzNubP7
 PgYh4fIcT4pJd2RYlV8GFWUPvNBvG4ZmWnQ0gF3bKz5VcmQ/tWQz9uivJYCM3fzqwDJY
 fJvQn9NL2HfCupW1aRdm2tDMQ+F7QjzJFIOOUyLY4F+GZuNvrpStmfq3RbdJvNYKsdek
 7BU3LyPM94dWsJEI7mEDI4f3+Qbp7zYNdDEQoJq2dswnXVYS6wA/fQU0A+Ohz4uX0BKQ
 Ee5kOpBzG3DqRH8yiP7ZvZwjjcQwFNqcwTHGZ8u1JtO9Be90yNRGE+x6Wv7FQtmMjzu+
 uyrg==
X-Gm-Message-State: APuU4Z/H8quwBkIiL2vXkon3YlcnXX9ajNHwitKYhUmbSxpZ30TXUg9U
 VU/2rvrHAnZB+LIShevd+Y2nPka2o81ZLsMtKwi5pQlcBSqkA/QOCXvFYksMTa6kHl5lojKBf6N
 OHJ9JJbOl0Lw6bva5tk3K2Dp+oRZS3ypEBV6CK2WOqG3UTWz8rDQ5QDIl/uHVn5Dcy7TzbzdCP4
 W5pyLLXQ==
X-Gm-Gg: AZFdTZdugwI/B47MjREEeLlDI5XRkiNFYwGTm6Y2lSSYWavxA7X4js0ueUNINCDRAwu
 /49o5Z1AgnGD/KpLczsy9TkmKxRiqx/YHkPDvAa3pFRbSBxZb7VgQi3MjFjYWbvHBqKwVzlkM5P
 eI7Nf/kCkvMt/YaACFbVXmZNgZsVHX+Ma+22yVPHASlGfgfiImT4sbhwhFr4ydOlMixifXvjxAU
 8lszx1an8moatiBJKX8MSHB6ewgdw7AckI6jKGB8XkvqJ9S4QE6p7w/naXfZic01XETiBINufAr
 tQ5s5/zV8o3Os6yJpyA65MIpH7gpWZHjHJ/qqJPRKhBrVvnOS2TyyuZ7ba10VVcBxHCqiAR8oiv
 BUefjdXsMRT1qZptch6GNtiz4E46tr2KCk30k1+2wCIPp3iH5GVaAQNFgsyIgnok8JrtN7nriMk
 ASBmmRDC36iA6TmQdE1ZOfbfCJOcdxPKRc/4C0DIWdUAR8mtJfdt8fqy4n4vVjE5iFBvJNwytWV
 Ny9X/v5oYkk1g3y79KZYJFqqZRaBM8a3e0+SB617urRzivLzcCQ/6EZf+NUkXrPj6woj1GmK0+R
 X61KtW8Lf6+zmvAvw3Gd80PQsck35cGURGJgZZmZr6aa5KIjZpigpdkSzIclMiFEXv58iSgqWBm
 glzcxQhDUjN/XIiZtNDHUOu6RhVE1EZ9/4zJAZ4KO6eNTt1sXQBUIK6GrVsAzlcOcEZb0g9aVkl
 miKsQtBFH3xHFEsB7o/3WMLAOHScWFo8ZpdXcWC6e7wpcwFFOFUZtNGyIadI4=
X-Received: by 2002:a05:600c:83c8:b0:4a1:88df:8a2a with SMTP id
 5b1f17b1804b1-4bd896af7fcmr14376265e9.13.1797272020353; 
 Mon, 14 Dec 2026 10:13:40 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28aebf83sm266252355e9.4.2026.12.14.10.13.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 10:13:40 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 18:13:39 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I5d5781c81fbea73833a9bd6196c583fa18973a57
X-Gerrit-Change-Number: 2397
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2397?usp=email>
X-Gerrit-Commit: b75291f093591eb709e55d7b6e722e2eb0ea8e26
In-Reply-To: <gerrit.1796240098000.I5d5781c81fbea73833a9bd6196c583fa18973a57@gerrit.openvpn.net>
References: <gerrit.1796240098000.I5d5781c81fbea73833a9bd6196c583fa18973a57@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjQwMDk4MDAwLkk1ZDU3ODFjODFmYmVhNzM4MzNhOWJkNjE5NmM1ODNmYTE4OTczYTU3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1f7879e895f6b9e410863d55480092477c1d35b9-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdAYV-000000004jP-12Hm
Subject: [Openvpn-devel] [S] Change in openvpn[master]: ssl: don't report a
 missing string length as success
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============0135384753882288973=="
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0135384753882288973==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="PUt3hr5K04Q="; charset=UTF-8

--PUt3hr5K04Q=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, R=C4=
=83zvan Cojocaru=2E

Hello Arne Schwabe, Frank Lichtenheld, 

I'd like you =
to reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2397?usp=3Demail

to look at the new patch set (#2)=2E

The foll=
owing approvals got outdated and were removed:
Code-Review-1 by Frank Licht=
enheld


Change subject: ssl: don't report a missing string length as succe=
ss
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

ssl: don't=
 report a missing string length as success

read_string() negated the resul=
t of buf_read_u16(), so a length that
couldn't be read (-1) came back as 1,=
 a successful read of an empty
string=2E A key method 2 message that ended =
before the options, username
or password was accepted as if they had been s=
ent=2E

Return -1 when the length can't be read and handle a zero length
se=
parately=2E Document where each result leaves the buffer=2E

Change-Id: I5d=
5781c81fbea73833a9bd6196c583fa18973a57
Signed-off-by: Razvan Cojocaru <razv=
anc@mailbox=2Eorg>
---
M src/openvpn/ssl=2Ec
1 file changed, 18 insertions(=
+), 7 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn =
refs/changes/97/2397/2

diff --git a/src/openvpn/ssl=2Ec b/src/openvpn/ssl=
=2Ec
index acdc7e5=2E=2E527d056 100644
--- a/src/openvpn/ssl=2Ec
+++ b/src/=
openvpn/ssl=2Ec
@@ -1895,20 +1895,31 @@
  * buffer \c buf=2E Will return th=
e non-negative value if reading was successful=2E
  * The returned value wi=
ll include the trailing 0 byte=2E
  *
- * If the message is over the capaci=
ty or could not be read
- * it will return the negative length that was in =
the
- * header and try to skip the string=2E If the string cannot be skippe=
d, the
- * buf will stay at the current position or position + 2
+ * If the=
 header itself cannot be read, -1 is returned and the buffer stays
+ * at t=
he current position=2E If the length reported by the header is zero,
+ * ze=
ro is returned and the buffer is at position + 2=2E If the length reported
=
+ * by the header is bigger than @p capacity, \c -length is returned and th=
e
+ * buffer is either at position + 2 + length or position + 2 (depending =
on
+ * whether @c length is also bigger than the length of the buffer)=2E I=
f the
+ * length reported by the header is not bigger than @p capacity but =
the
+ * string cannot be read, \c -length is returned and the buffer is at
=
+ * position + 2=2E
  */
 static int
 read_string(struct buffer *buf, char =
*str, const unsigned int capacity)
 {
     const int len =3D buf_read_u16(b=
uf);
-    if (len < 1 || len > (int)capacity)
+    if (len < 0)
+    {
+   =
     return -1;
+    }
+    if (len =3D=3D 0)
+    {
+        return 0;
+  =
  }
+    if (len > (int)capacity)
     {
         buf_advance(buf, len);
-
=
-        /* will also return 0 for a no string being present */
         re=
turn -len;
     }
     if (!buf_read(buf, str, len))

-- 
To view, visit ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2397?usp=3Demail
To unsubscribe, o=
r for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/setti=
ngs?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Ge=
rrit-Branch: master
Gerrit-Change-Id: I5d5781c81fbea73833a9bd6196c583fa1897=
3a57
Gerrit-Change-Number: 2397
Gerrit-PatchSet: 2
Gerrit-Owner: R=C4=83zva=
n Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-open=
vpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2E=
com>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Ger=
rit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attentio=
n: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichte=
nheld <frank@lichtenheld=2Ecom>

--PUt3hr5K04Q=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, R=C4=83zvan Cojocaru=
=2E </p>
<p>R=C4=83zvan Cojocaru <strong>uploaded patch set #2</strong> to =
this change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2397?usp=3Demail">View Change</a></p><p>The following approvals got outdate=
d and were removed:
Code-Review-1 by Frank Lichtenheld</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">ssl=
: don&#39;t report a missing string length as success<br><br>read_string() =
negated the result of buf_read_u16(), so a length that<br>couldn&#39;t be r=
ead (-1) came back as 1, a successful read of an empty<br>string=2E A key m=
ethod 2 message that ended before the options, username<br>or password was =
accepted as if they had been sent=2E<br><br>Return -1 when the length can&#=
39;t be read and handle a zero length<br>separately=2E Document where each =
result leaves the buffer=2E<br><br>Change-Id: I5d5781c81fbea73833a9bd6196c5=
83fa18973a57<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt=
;<br>---<br>M src/openvpn/ssl=2Ec<br>1 file changed, 18 insertions(+), 7 de=
letions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospa=
ce,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet=
:29418/openvpn refs/changes/97/2397/2</pre><pre style=3D"font-family: monos=
pace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/ssl=
=2Ec b/src/openvpn/ssl=2Ec</span><br><span>index acdc7e5=2E=2E527d056 10064=
4</span><br><span>--- a/src/openvpn/ssl=2Ec</span><br><span>+++ b/src/openv=
pn/ssl=2Ec</span><br><span>@@ -1895,20 +1895,31 @@</span><br><span>  * buff=
er \c buf=2E Will return the non-negative value if reading was successful=
=2E</span><br><span>  * The returned value will include the trailing 0 byte=
=2E</span><br><span>  *</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>- * If the message is over the capacity or could not be read</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">- * it will return the negative leng=
th that was in the</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * =
header and try to skip the string=2E If the string cannot be skipped, the</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">- * buf will stay at the=
 current position or position + 2</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+ * If the header itself cannot be read, -1 is returned and th=
e buffer stays</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * at=
 the current position=2E If the length reported by the header is zero,</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ * zero is returned and =
the buffer is at position + 2=2E If the length reported</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+ * by the header is bigger than @p capa=
city, \c -length is returned and the</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+ * buffer is either at position + 2 + length or position +=
 2 (depending on</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * =
whether @c length is also bigger than the length of the buffer)=2E If the</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * length reported by=
 the header is not bigger than @p capacity but the</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+ * string cannot be read, \c -length is retu=
rned and the buffer is at</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+ * position + 2=2E</span><br><span>  */</span><br><span> static int</=
span><br><span> read_string(struct buffer *buf, char *str, const unsigned i=
nt capacity)</span><br><span> {</span><br><span>     const int len =3D buf_=
read_u16(buf);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if =
(len &lt; 1 || len &gt; (int)capacity)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    if (len &lt; 0)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+        return -1;</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (le=
n =3D=3D 0)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        return 0;</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+    if (len &gt; (int)capacity)</span>=
<br><span>     {</span><br><span>         buf_advance(buf, len);</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        /* will also return 0 for a no string being p=
resent */</span><br><span>         return -len;</span><br><span>     }</spa=
n><br><span>     if (!buf_read(buf, str, len))</span><br></pre><p>To view, =
visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2397?usp=3Demai=
l">change 2397</a>=2E To unsubscribe, or for help writing mail filters, vis=
it <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings=
</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><di=
v itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"=
><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2397?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div><=
/div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
=
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"d=
isplay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Ger=
rit-Change-Id: I5d5781c81fbea73833a9bd6196c583fa18973a57 </div>
<div style=
=3D"display:none"> Gerrit-Change-Number: 2397 </div>
<div style=3D"display:=
none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner:=
 R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&g=
t; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &=
lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-C=
C: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvan=
c@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: A=
rne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display=
:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;=
 </div>

</body></html>
--PUt3hr5K04Q=--


--===============0135384753882288973==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0135384753882288973==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0135384753882288973==--

