Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C0ED606A32C
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 19:35:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=X5IG2vK+;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=O0w5YIA+;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=mWkeg0mN;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Gbx3FKzj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=H7scMRzn6jhqc3dOkne+HP3CsntiBU8tML6PTnppqdE=; b=X5IG2vK+Q8AG3GPG7sfTBIpXJl
	n9iLAn8fpkoVZ/vJoyYeDkA5C2iNOBPeUYv8o5piTVJFBG4h/9fwCk3MTu9yHDx0BibpNqLRVFySC
	SwIo4W63MHD3X76Qx7eSGIp1KpeyVaoe1lA6WtjeLgWbTV2zymj0gMiPp/+wco6J3thQ=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYq6g-000000005xz-2GOe;
	Wed, 02 Dec 2026 19:35:10 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYq6f-000000005xp-44z1
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 19:35:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PG0Z1K2uBxnFVoNMabb8ZrhTF2DlGR024grouOJBVqM=; b=O0w5YIA+YXTpVy4mkXdT7wEc5l
 OeKUMAO4a6winRWJe2M+pqUKK9j8ixmk8F4HkDDYeaPQoG9YSH7XM7eHGO/PMORiVccTlBMS8YYC5
 ZkaCc3PJQvWE7NwMxn7uV/xTc88xmdDqRzearE4CbIdFDXpf7XPZTKnJwcwUxjtsSU3A=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PG0Z1K2uBxnFVoNMabb8ZrhTF2DlGR024grouOJBVqM=; b=mWkeg0mNCKPX8md8yHMXdC0VwS
 XYwBSsreiRaTX/MI4jVxE1KRk5wnyA6nCdTsPi9hH5E319GSd2ojA/GYNQjCJ3AuTuJuwflxdtf67
 fgjobu3cMA63fl2AeL4WXjVN7oL9x537I5sCOM/LCRYA12hFZqOBIpqbsrxHYGnY6TXU=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYq6e-0000000006X-0Ndt for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 19:35:09 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4a358881793so7228628f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 11:35:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796240101; x=1796844901; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=PG0Z1K2uBxnFVoNMabb8ZrhTF2DlGR024grouOJBVqM=;
 b=Gbx3FKzjW7ldmmauqYEDL+ehLa13ai7X8Z2LR1PQAomoZct7ink5Lbhu0mfxG9uyEu
 ORuN/ZDOM+l5jFIJ7XSVnkqjsaeB7DEFpsjGQNM3e7CL+cNFm3UtUX7MhLsz4k0xArji
 M6YuJuzKsVlAEDzGc35d/Gbu9xqfetDr6V4t15cbho/9OKrAb1so8dCcV1jds/dy9T3O
 jXcnPuwIvYmp89Cf2QF69CpF3BLwQEi7Qjj3j4yWc/YgDRToUB0s7W9Z+DCVHWyENpeM
 aRPwB5+qF8hYtlBTsDCxgcf/uQroB1Q8yO66GgBZtCSlRbq8xeYi2SxdDYgY25iqv07r
 kzsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796240101; x=1796844901;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PG0Z1K2uBxnFVoNMabb8ZrhTF2DlGR024grouOJBVqM=;
 b=mX7FabjENz5dGbD5DWIXnLK3/Sz5zX/V/bDTHhuUnd3t5tj8BxMj9YRaDfcj/Ki5/e
 5l/6vZt7jRPmnP1CxBWQeuphq8wTfQDjQ4ugBxFq+LK6NkWAx2EedKdEFq+H99fm38F7
 vYYiztFOqiwWD1UVZvRyuOUjoCHxuEU2ud/cPSdvO1ucOP1/uIdrCiM6V7C8+zhuVrq8
 GjezO1WwM4+ZQJHhnbbF97FXs+XMzCJMhmeW5CLIy8rzR4YR2eQZ+TPfaAQ2bL1OIOkj
 mpLBJUVQ2thGK3epwnM9e28QXTbh15IquoGkS0MUqYjCpXo6tRrHazUgHi7r0hSfGdhL
 R4dA==
X-Gm-Message-State: APuU4Z9I13gIwOOp64tJQQ3VfHiVL9iLQgd2wkE13VaIB22kAmOkWHHh
 kgLxlHLkbAKWP49SApgKYC5kaAOVmzCr/DZNf+/thgcJsd0jhtGDtZjRqsfzCKeLHUac0GRTMY9
 8SI7rVz5KHFtLxpGRMGKhAcdMiESJzzTvFH3GZEGHFQ3yw9GuV3j2U/0zJbqr02kkSwy6RNAiuC
 PtnewXEg==
X-Gm-Gg: AZFdTZcuy4eqis0wt/QBob2ohxkKlAcE3ONcFcGggohgZG2+mgmMNKoQUJp6pl9wrBj
 ojuEcTOhm33VVkiFQaCidmkq7ewasXqz/wh3nDb3bISjEo//Pf/wT2HV18V44WsG/4LUWS1kSFs
 ohkkzLBszNoSkd/+L8QrkDYTi+zrlZrM8VoTH0T9sqgzMirxUNe7BDds305XBK6HgA3cFCJblzq
 pIOi3RDt8OkPb9UvI+1VGpfljhLSHxHTCFMX1lHm90HWCY6+Y+EWaXRh/SCSKMQiOLP/gxhSDtX
 cMFuVR1DKJEv2acK43iaFsLO+O/6Cni/nvI88mznzKyj7k7cKx1mDENLTovH2wjmxZGt/1gS3wP
 n5v+rHk0jLvPM92bf/D21mek5KpSJ5t37NRxp+ypog44IJW+z6wfz2rbgrSIIgG0/z0IjJouckS
 XBEqVvmw9RMwlslOOBQ5xVkqJFhOMImUGUi1emtRiW6nb2RzOn81eDhAvVhGfVFXxw62nDrg4w2
 UTvpPuFTomBlWGzEpSQ5X3ckVrhNtLLSGp5iboQt6pePzqf9+ua2x3w5SQYYvJNOj0qExMgL9xq
 kxrDzBC0LpPsCXyx3vKa8WkI3WLW5qxW+CEifl+EcpK5+v88A0u3rBNm2QAzw+BIywjwrLNkNtJ
 Bu6B5Hpqs+uCg+l3tRJK/XGE6H8SW+/8vC7xmTv+mHTUkkPfqERfP6C8bD7sjulSzQL6ZODp5Yy
 FpfRH0THAiDmwp+Jk=
X-Received: by 2002:a05:6000:490f:b0:492:a72:9303 with SMTP id
 ffacd0b85a97d-4abb47b242fmr79948468f8f.22.1796240101363; 
 Wed, 02 Dec 2026 11:35:01 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6baa3c4dsm66801965f8f.46.2026.12.02.11.34.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 11:34:59 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 19:34:59 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I5d5781c81fbea73833a9bd6196c583fa18973a57
X-Gerrit-Change-Number: 2397
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2397?usp=email>
X-Gerrit-Commit: a50426c9b47359b89c672c79c33ae8535b51dcae
References: <gerrit.1796240098000.I5d5781c81fbea73833a9bd6196c583fa18973a57@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjQwMDk4MDAwLkk1ZDU3ODFjODFmYmVhNzM4MzNhOWJkNjE5NmM1ODNmYTE4OTczYTU3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <41dd5dd57d6552fe425e55d90e69c6e9f7cd341b-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xYq6e-0000000006X-0Ndt
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: ssl: don't report a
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
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8968795494667022517=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8968795494667022517==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="/IXMFLm+EN0="; charset=UTF-8

--/IXMFLm+EN0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2397?usp=3Demail

to review the following change=2E
=


Change subject: ssl: don't report a missing string length as success
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

ssl: don't repor=
t a missing string length as success

read_string() negated the result of b=
uf_read_u16(), so a length that
couldn't be read (-1) came back as 1, a suc=
cessful read of an empty
string=2E A key method 2 message that ended before=
 the options, username
or password was accepted as if they had been sent=2E=


Return -1 when the length can't be read=2E

Change-Id: I5d5781c81fbea7383=
3a9bd6196c583fa18973a57
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eo=
rg>
---
M src/openvpn/ssl=2Ec
1 file changed, 6 insertions(+), 1 deletion(-=
)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/97/=
2397/1

diff --git a/src/openvpn/ssl=2Ec b/src/openvpn/ssl=2Ec
index acdc7e=
5=2E=2E024e327 100644
--- a/src/openvpn/ssl=2Ec
+++ b/src/openvpn/ssl=2Ec
@=
@ -1898,12 +1898,17 @@
  * If the message is over the capacity or could not=
 be read
  * it will return the negative length that was in the
  * header =
and try to skip the string=2E If the string cannot be skipped, the
- * buf =
will stay at the current position or position + 2
+ * buf will stay at the =
current position or position + 2=2E If the header
+ * itself cannot be read=
, -1 is returned=2E
  */
 static int
 read_string(struct buffer *buf, char =
*str, const unsigned int capacity)
 {
     const int len =3D buf_read_u16(b=
uf);
+    if (len < 0)
+    {
+        return -1;
+    }
     if (len < 1 |=
| len > (int)capacity)
     {
         buf_advance(buf, len);

-- 
To view,=
 visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2397?usp=3Demail
To unsub=
scribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: ope=
nvpn
Gerrit-Branch: master
Gerrit-Change-Id: I5d5781c81fbea73833a9bd6196c58=
3fa18973a57
Gerrit-Change-Number: 2397
Gerrit-PatchSet: 1
Gerrit-Owner: R=
=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <=
arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>

--/IXMFLm+EN0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2397?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">ssl: don&#39;t report a missing string length as succes=
s<br><br>read_string() negated the result of buf_read_u16(), so a length th=
at<br>couldn&#39;t be read (-1) came back as 1, a successful read of an emp=
ty<br>string=2E A key method 2 message that ended before the options, usern=
ame<br>or password was accepted as if they had been sent=2E<br><br>Return -=
1 when the length can&#39;t be read=2E<br><br>Change-Id: I5d5781c81fbea7383=
3a9bd6196c583fa18973a57<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailb=
ox=2Eorg&gt;<br>---<br>M src/openvpn/ssl=2Ec<br>1 file changed, 6 insertion=
s(+), 1 deletion(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family=
: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopen=
vpn=2Enet:29418/openvpn refs/changes/97/2397/1</pre><pre style=3D"font-fami=
ly: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/ope=
nvpn/ssl=2Ec b/src/openvpn/ssl=2Ec</span><br><span>index acdc7e5=2E=2E024e3=
27 100644</span><br><span>--- a/src/openvpn/ssl=2Ec</span><br><span>+++ b/s=
rc/openvpn/ssl=2Ec</span><br><span>@@ -1898,12 +1898,17 @@</span><br><span>=
  * If the message is over the capacity or could not be read</span><br><spa=
n>  * it will return the negative length that was in the</span><br><span>  =
* header and try to skip the string=2E If the string cannot be skipped, the=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * buf will stay at t=
he current position or position + 2</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+ * buf will stay at the current position or position + 2=2E=
 If the header</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ * it=
self cannot be read, -1 is returned=2E</span><br><span>  */</span><br><span=
> static int</span><br><span> read_string(struct buffer *buf, char *str, co=
nst unsigned int capacity)</span><br><span> {</span><br><span>     const in=
t len =3D buf_read_u16(buf);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    if (len &lt; 0)</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   return -1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }<=
/span><br><span>     if (len &lt; 1 || len &gt; (int)capacity)</span><br><s=
pan>     {</span><br><span>         buf_advance(buf, len);</span><br></pre>=
<p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/239=
7?usp=3Demail">change 2397</a>=2E To unsubscribe, or for help writing mail =
filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dema=
il">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Email=
Message"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg=
/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2397?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chan=
ge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newchan=
ge </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div =
style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:=
none"> Gerrit-Change-Id: I5d5781c81fbea73833a9bd6196c583fa18973a57 </div>
<=
div style=3D"display:none"> Gerrit-Change-Number: 2397 </div>
<div style=3D=
"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerr=
it-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc254=
9=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &l=
t;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:=
none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </=
div>

</body></html>
--/IXMFLm+EN0=--


--===============8968795494667022517==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8968795494667022517==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8968795494667022517==--

