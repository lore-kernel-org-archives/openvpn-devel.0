Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F1C606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:48:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZrXR1kTv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RWIO7WZR;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=BHZTlG6u;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=I6ilOhB/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lDxRFiXFsUHPV+AuLPgqAzDmoABN5ct7oH1jc94LTxg=; b=ZrXR1kTvOui17e2Uf6UEH9ij4P
	QvRxoPmnm1vIw4qbvqqAqZDDYQK4uJP3JUNEqmsotqgdEGCckPb3I0LyUz6A9EfDptK2JyZ6/6S0D
	H1a919Wwh6trNIl5VsLLwj3HwQurC4D/T7WkFUZmnvwHcet4jiRjqGymf4EZEZBdryYA=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY4YE-000000006EH-19py;
	Mon, 30 Nov 2026 16:48:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY4Y4-000000006DQ-2AK4
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 16:48:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CDKnT549EEBm0njyUuhhmlw0kkpJ3zgk9FCZVkOR088=; b=RWIO7WZRiC8bNcW6iQlAfOwHub
 xYv3e7aKPpcyZAaSBQqsn27I7gS1jkz63CBI1i+M8lY0SsiFfmgC7YdSnb2q7pemeSE/wq8aYYFIK
 ilNQehwBBzBjEBp8VPmpN9Oy38kF0TfVu8uUzqxGiGHxaiyee1auBTIJ60uNPIddpVcs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CDKnT549EEBm0njyUuhhmlw0kkpJ3zgk9FCZVkOR088=; b=BHZTlG6uLEuNxOqX3Y/zTTS3GO
 yn3YscLfCwYyoaUTLS5M3lnHaM/G8OXmkqx6Bdm94TsYRQoH+OQExivap7EiIpDQ5xGyOFr6TafNI
 ocfBEOt+UI6+sm56NXr22AXLyTJSYblujWp3jQQkb5K0VnG9OaJ+aBOjbY96d78M3tuI=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY4Y0-000000001XJ-0SEm for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 16:48:13 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so6404334f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 08:48:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796057285; x=1796662085; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=CDKnT549EEBm0njyUuhhmlw0kkpJ3zgk9FCZVkOR088=;
 b=I6ilOhB/qnGa/YTTiCLI9jYfesZDUY+QH/ApVLmeeRpC8ObQtQh6CP2F4L2ppAggOw
 BoCvOq0VICTrKM1zuGJLuTCx1Ej3eEhVVdbjIeWiWDPitMt6XPD1nK+0MKDc4IcvakI1
 AI9PrQP5FDVVf0sN5c8Q891euNKTAv13I3z8HTzDX8SbpP29sjlfdWmka+6DLZFnuOkH
 8H2xU/s1cGfNrwIwLvqabTv1xsRjHcjyrWRfPpC5xvoxj+FNPmJuzz6rq0Dc0f7ia4XC
 7izrXf13OO2itsj/xNq03sS8n5jQZH9X71utE6lYsGy2ar3BkJB7LYHLZnQLYREsjzu+
 HX2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796057285; x=1796662085;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=CDKnT549EEBm0njyUuhhmlw0kkpJ3zgk9FCZVkOR088=;
 b=zzbV/N0pVtiBvSsaxUq1LhM3ConWjotxud8HHCmA/4NISEokOtg4QUmRtkepzkZMVU
 cRnDAt21opvLa5GBVHqEast2uIl20lH5Ls9Ruvd7Gdo4j80vKbW7c836LY+u4w2TUKBS
 3831RNYuYo4YuYsVCTYfbLf+mmITMdQoaeBHnxLoZlNYuIr+W1364OS0tGC3ERPgLZsx
 BCBFs/B8CeaM6e5ubcM12dtMb/4PoKHyRAaP6ZRT4TaP53kXkFRFnAxxcsRuH6cYGGKv
 LzKnMAszBChhaUI+wTxL285PsHZOEHhrctwfXE0Lw7l3fW8cUtDwHT3+xQZdebRK4SZj
 Cfkw==
X-Forwarded-Encrypted: i=1;
 AL+hErE/vmkethpICzlw7IVoZXIoYFSoEBfVIOkG0eJ2FT3Kgonf+s6oGMrzYBSthDqy0tIF67l6WN8kATrrAf8K@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/Su43BSFF+Ff9/NAsehwNr69CeHJb6GnynAQqf7c6EKEpEtdI6
 10g7Lb4t724WJmGNe6Xpa6ltRnMHpiyjxtp1G14uwBRIT/MPEGcJxhjgphqHcL5wnyg07Nzizf9
 gZ7P0z1zINDHxXKyta9SuW/mTlmvOObwptbo7YNQofgRUIyPDno3HHqrC38vYttwXKIFo
X-Gm-Gg: AZFdTZe+ZBGBYNLH+L3gWQ/qmhL45mgcQ4CT5q+8tZHz2okL2QJkzLPIkE2xVx7Bbnt
 2fbhiz1jHjadnMGt3gLgXBQBejw/nJZJpgLkiVzUUW2r4SVx07jp2idXl7c8Vk5EJGIugAm/KDF
 ssfjnbI2h6/gqlhrdPvStg4u0QnFxlIzxEDZrk3V/EEwfxzHxyXbXlfyeCqat+IRjj39nyM7YJ1
 r/Y69V5Ab6O8upRdnz6YH0td0AqvoqdnwwzfKk2IxInExHDKd6pTn8aq+iDoaMio8sbh8N2votI
 9/WkLjrgIEtVPsBhvw+UNBNS6pl92asj7xUAIbcFAfdA3bq/tNT+kLZaJcPd+iwdVsiCS4S1q6Y
 LyE4c2yFmU+gSxpqefE8bZjzUSdIo1/tAPL+/GZkdzpGfrLUvUbpbwxl70Pr6qZgO/tGDU+fpY7
 uuJ0wRkoSTFJfzZtvEsp6EEzRnjDt3HalPVvlZiau9AObyZJOsMNRC0195qTbnYJaV7pVhWJ/Le
 wD78ZyqtNjnw1CpryzVr88MkFbLg3iy25ncTfOhPlGihIZlrP9WZs4+3FmMLcW+ixaSqzm3rWcj
 AHRV5YLnTZYiLm2a0KMuxD0d2dSfFHvpRmwiCB4B9bcaqFOT2FDyi8X+uIt9WRVliFmzFE4zJ3g
 cBywHF47mYSTCm93BpD25h9qDF9AeyvH5SVXwOdHxZtLRp6Uw0Ts77dyDvj/rqypiFA+zCk8U6+
 NwvMnJxi7GyIZi+QI=
X-Received: by 2002:a5d:64c9:0:b0:4a6:bc53:2478 with SMTP id
 ffacd0b85a97d-4abb0d5256fmr66735893f8f.13.1796057285180; 
 Mon, 30 Nov 2026 08:48:05 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b10b5f6sm61603612f8f.34.2026.11.30.08.48.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 08:48:04 -0800 (PST)
X-Google-Original-From: "Matthieu Baerts (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 16:48:02 +0000
To: Gianmarco De Gregori <gianmarco@mandelbit.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Iebd0a97029c53e210641adecd754e31444c5b398
X-Gerrit-Change-Number: 2226
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2226?usp=email>
X-Gerrit-Commit: b41dd667a5ab80d01c805a693fefc70fb224fd8a
X-Gerrit-Comment-Date: Mon, 30 Nov 2026 16:48:02 +0000
In-Reply-To: <gerrit.1795171307000.Iebd0a97029c53e210641adecd754e31444c5b398@gerrit.openvpn.net>
References: <gerrit.1795171307000.Iebd0a97029c53e210641adecd754e31444c5b398@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1MTcxMzA3MDAwLkllYmQwYTk3MDI5YzUzZTIxMDY0MWFkZWNkNzU0ZTMxNDQ0YzViMzk4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <7738edac030b5c2227645e4056628c4d834d3d8a-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY4Y0-000000001XJ-0SEm
Subject: [Openvpn-devel] [L] Change in openvpn[master]: Keep MPTCP subflows
 out of the tunnel
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Matthieu Baerts \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, matttbe@kernel.org, gianmarco@mandelbit.com,
 openvpn-devel@lists.sourceforge.net, antonio@mandelbit.com
Cc: "Matthieu Baerts \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>, matttbe@kernel.org,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6765951831458066712=="
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,PDS_BAD_THREAD_QP_64,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6765951831458066712==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="4zK/UQuVSGU="; charset=UTF-8

--4zK/UQuVSGU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Antonio Quartulli, Arne Schwabe, Gian=
marco De Gregori=2E

Matthieu Baerts has posted comments on this change by =
Gianmarco De Gregori=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2226?u=
sp=3Demail )

Change subject: Keep MPTCP subflows out of the tunnel
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

(1 c=
omment)

File src/openvpn/init=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2226/comment/6a891505_d4d4d09f?usp=3Demail :
PS1, Line 1720:     if (g=
etsockopt(sock->sd, SOL_MPTCP, MPTCP_SUBFLOW_ADDRS, &hdr, &len) !=3D 0
> It=
's a size query, with only the header the kernel fills in num_subflow that =
sizes the buffer for th [=E2=80=A6]
An alternative is to use a fixed local =
size, "big enough", e=2Eg=2E 4 is probably good enough for most use-cases, =
more than 8 is for rare cases probably=2E So your `sf` structure could be a=
n address, not a pointer, with `a[8]` (or `a[4]`)=2E Similar to what is don=
e in MPTCP selftests with `2`: https://github=2Ecom/multipath-tcp/mptcp_net=
-next/blob/a0e6032ea08796a7826cd10513413cd424034352/tools/testing/selftests=
/net/mptcp/mptcp_sockopt=2Ec#L447-L460

I don't think you need to support m=
ore, but if it is really important to look at all addresses, you could add =
a parameter to `do_init_mptcp_subflow_routes()` with the maximum number of =
subflows, and call it again:

```
static void
do_init_mptcp_subflow_routes(=
struct context *c, __u32 sf_max)
{
    struct
    {
        struct mptcp_su=
bflow_data d;
        struct mptcp_subflow_addrs a[sf_max];
    } *sf;

  (=
=2E=2E=2E)
  
  if (getsockopt(fd, SOL_MPTCP, MPTCP_SUBFLOW_ADDRS, &sf, &le=
n) < 0)
      return;

  if (sf=2Ed=2Enum_subflows > sf_max) {
    do_init_=
mptcp_subflow_routes(c, sf_max);
    return;
  }

  (=2E=2E=2E) // route_(=
=2E=2E=2E)
}
```



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2226?usp=3Demail
To unsubscribe, or for help writing mail filters, v=
isit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageTyp=
e: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: =
Iebd0a97029c53e210641adecd754e31444c5b398
Gerrit-Change-Number: 2226
Gerrit=
-PatchSet: 2
Gerrit-Owner: Gianmarco De Gregori <gianmarco@mandelbit=2Ecom>=

Gerrit-Reviewer: Antonio Quartulli <antonio@mandelbit=2Ecom>
Gerrit-Review=
er: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: Matthieu Baerts
Ge=
rrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Att=
ention: Antonio Quartulli <antonio@mandelbit=2Ecom>
Gerrit-Attention: Arne =
Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gianmarco De Gregori=
 <gianmarco@mandelbit=2Ecom>
Gerrit-Comment-Date: Mon, 30 Nov 2026 16:48:02=
 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: A=
ntonio Quartulli <antonio@mandelbit=2Ecom>
Comment-In-Reply-To: Gianmarco D=
e Gregori <gianmarco@mandelbit=2Ecom>

--4zK/UQuVSGU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Antonio Quartulli, Arne Schwabe, Gianmarco De Gregori=
=2E </p>
<p>Matthieu Baerts has posted comments on this change by Gianmarco=
 De Gregori=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2226?usp=3Demail">View Change</a></p><p>1 comment:</p><ul style=3D"list-sty=
le: none; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>File src/ope=
nvpn/init=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"=
margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2226/comment/6a891505_d4d4d0=
9f?usp=3Demail">Patch Set #1, Line 1720:</a> <code style=3D"font-family:mon=
ospace,monospace">    if (getsockopt(sock-&gt;sd, SOL_MPTCP, MPTCP_SUBFLOW_=
ADDRS, &amp;hdr, &amp;len) !=3D 0</code></p><p><blockquote style=3D"border-=
left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">It&#39;s a size que=
ry, with only the header the kernel fills in num_subflow that sizes the buf=
fer for th [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-s=
pace: pre-wrap; word-wrap: break-word;">An alternative is to use a fixed lo=
cal size, &quot;big enough&quot;, e=2Eg=2E 4 is probably good enough for mo=
st use-cases, more than 8 is for rare cases probably=2E So your `sf` struct=
ure could be an address, not a pointer, with `a[8]` (or `a[4]`)=2E Similar =
to what is done in MPTCP selftests with `2`: https://github=2Ecom/multipath=
-tcp/mptcp_net-next/blob/a0e6032ea08796a7826cd10513413cd424034352/tools/tes=
ting/selftests/net/mptcp/mptcp_sockopt=2Ec#L447-L460</p><p class=3D"blocks"=
 style=3D"white-space: pre-wrap; word-wrap: break-word;">I don&#39;t think =
you need to support more, but if it is really important to look at all addr=
esses, you could add a parameter to `do_init_mptcp_subflow_routes()` with t=
he maximum number of subflows, and call it again:</p><pre class=3D"blocks" =
style=3D"font-family: monospace,monospace; white-space: pre-wrap;">```<br>s=
tatic void<br>do_init_mptcp_subflow_routes(struct context *c, __u32 sf_max)=
<br>{<br>    struct<br>    {<br>        struct mptcp_subflow_data d;<br>   =
     struct mptcp_subflow_addrs a[sf_max];<br>    } *sf;</pre><pre class=3D=
"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;"=
>  (=2E=2E=2E)<br>  <br>  if (getsockopt(fd, SOL_MPTCP, MPTCP_SUBFLOW_ADDRS=
, &amp;sf, &amp;len) &lt; 0)<br>      return;</pre><pre class=3D"blocks" st=
yle=3D"font-family: monospace,monospace; white-space: pre-wrap;">  if (sf=
=2Ed=2Enum_subflows &gt; sf_max) {<br>    do_init_mptcp_subflow_routes(c, s=
f_max);<br>    return;<br>  }</pre><pre class=3D"blocks" style=3D"font-fami=
ly: monospace,monospace; white-space: pre-wrap;">  (=2E=2E=2E) // route_(=
=2E=2E=2E)<br>}<br>```</pre></li></ul></li></ul><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2226?usp=3Demail">change 222=
6</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2226?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ie=
bd0a97029c53e210641adecd754e31444c5b398 </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2226 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Gianmarco De Greg=
ori &lt;gianmarco@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> G=
errit-Reviewer: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: Matthieu Ba=
erts </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openv=
pn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> =
Gerrit-Attention: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvp=
n@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: G=
ianmarco De Gregori &lt;gianmarco@mandelbit=2Ecom&gt; </div>
<div style=3D"=
display:none"> Gerrit-Comment-Date: Mon, 30 Nov 2026 16:48:02 +0000 </div>
=
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"d=
isplay:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:none"> Com=
ment-In-Reply-To: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt; </div>
=
<div style=3D"display:none"> Comment-In-Reply-To: Gianmarco De Gregori &lt;=
gianmarco@mandelbit=2Ecom&gt; </div>

</body></html>
--4zK/UQuVSGU=--


--===============6765951831458066712==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6765951831458066712==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6765951831458066712==--

